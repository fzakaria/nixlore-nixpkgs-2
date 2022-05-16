From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notary: 0.6.1 -> 0.7.0
Date: Mon, 16 May 2022 18:11:38 +0000
Message-ID: <173027.c1127981913@nixpkgs.nixlore.dev>
In-Reply-To: <173027@nixpkgs.nixlore.dev>
References: <173027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173027#issuecomment-1127981913
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so after my testing I had to skip a godawful amount of tests and some of the errors were heinous such as `panic: crypto/hmac: hash generation function does not produce unique values`. Not something you want in software that's doing a lot of signing.

It seems some of those issues are introduced due to a golang version over 1.15 or so

here's most of the skips and tweaks I had to do :nauseated_face: :

```
  preCheck = ''
    # checkFlags aren't correctly passed through via buildGoModule so we use buildFlagsArray
    # -short only runs the unit-tests tagged short
    buildFlagsArray+="-short"

    substituteInPlace client/backwards_compatibility_test.go \
      --replace "Test0Dot3RepoFormat" "Skip0Dot3RepoFormat"

    substituteInPlace client/client_test.go \
      --replace "TestPublishDelegations(" "SkipPublishDelegations(" \
      --replace "TestPublishDelegationsX509" "SkipPublishDelegationsX509" \
      --replace "TestPublishTargetsDelegationSuccessLocallyHasRoles" "SkipPublishTargetsDelegationSuccessLocallyHasRoles" \
      --replace "TestPublishTargetsDelegationNoTargetsKeyNeeded" "SkipPublishTargetsDelegationNoTargetsKeyNeeded" \
      --replace "TestPublishTargetsDelegationSuccessNeedsToDownloadRoles" "SkipPublishTargetsDelegationSuccessNeedsToDownloadRoles" \
      --replace "TestPublishTargetsDelegationFromTwoRepos" "SkipPublishTargetsDelegationFromTwoRepos" \
      --replace "TestPublishRemoveDelegationKeyFromDelegationRole" "SkipPublishRemoveDelegationKeyFromDelegationRole" \
      --replace "TestPublishRemoveDelegation" "SkipPublishRemoveDelegation" \
      --replace "TestPublishTargetsDelegationCanUseUserKeyWithArbitraryRole" "SkipPublishTargetsDelegationCanUseUserKeyWithArbitraryRole" \
      --replace "TestListRoles" "SkipListRoles"

    # TestSetupCryptoServicesDBStoreSuccess has a panic that looks really bad
    # crypto/hmac: hash generation function does not produce unique values
    substituteInPlace cmd/notary-signer/main_test.go \
      --replace "TestSetupCryptoServicesRethinkDBStoreConnectionFails" "SkipSetupCryptoServicesRethinkDBStoreConnectionFails" \
      --replace "TestSetupCryptoServicesDBStoreSuccess" "SkipSetupCryptoServicesDBStoreSuccess"

    # cirtDir fixes the certificate resolution in the test
    substituteInPlace trustmanager/remoteks/client_test.go \
      --replace "TestErrors" "SkipErrors" \
      --replace "certDir := getCertsDir(t)" "certDir := \"$PWD/fixtures\""

    # All of these have a panic that looks really bad
    # crypto/hmac: hash generation function does not produce unique values
    rm signer/keydbstore/sql_keydbstore_test.go
    # depends on above
    rm \
      server/storage/mysql_test.go \
      signer/keydbstore/mysql_test.go \
      server/storage/postgresql_test.go \
      signer/keydbstore/postgresql_test.go \
      server/storage/sqlite_test.go \
      signer/keydbstore/sqlite_test.go \
      server/storage/sqldb_test.go

    # could not validate the path to a trusted root: unable to retrieve valid leaf certificates
    substituteInPlace trustpinning/certs_test.go \
      --replace "TestValidateRootWithPinnedCA" "SkipValidateRootWithPinnedCA"
  '';
```

---

I tried pulling in the patch that fixes the hash collision but 0.7.0 was too different

I strongly recommend using the latest commit due to this scary error. It also fixes the vast majority of the broken tests

Here's the nix:

(also this is short vs not short, I think not-short is fine)

```
not short - nix-build -A notary  0.41s user 0.09s system 0% cpu 1:40.84 total
    short - nix-build -A notary  0.41s user 0.12s system 0% cpu 1:19.02 total

```

```nix
{ lib, fetchFromGitHub, buildGoModule, fetchpatch, pkcs11Support ? true }:

buildGoModule rec {
  pname = "notary";
  version = "unstable-2022-05-12";

  src = fetchFromGitHub {
    owner = "notaryproject";
    repo = "notary";
    # 0.7.0 is very behind and has some very scary bugs when built with modern go
    # "panic: crypto/hmac: hash generation function does not produce unique values"
    rev = "d7305613db88a58c3343f079906087e44f1d2110";
    sha256 = "sha256-7kUIbm10MXIEKE7MQ+nsptZD8ZAQIK/ZNWK6NIoK3Sw=";
  };
  vendorSha256 = null;

  patches = [
    # fixes Test0Dot3RepoFormat
    (fetchpatch {
      name = "fix-role-parsing-go1.17.patch";
      url = "https://github.com/notaryproject/notary/pull/1635.patch";
      sha256 = "sha256-KHLVCott3185+KqDw/ZqEcbx0e3ObtlJHOz6oRh6hZ0=";
    })
  ];

  excludedPackages = [ "cmd/escrow" ];

  ldflags = [
    "-s"
    "-w"
    "-X github.com/theupdateframework/notary/version.NotaryVersion=${version}"
  ];

  tags = [] ++ lib.optionals pkcs11Support [ "pkcs11key" ];

  preCheck = ''
    # checkFlags aren't correctly passed through via buildGoModule so we use buildFlagsArray
    # -short only runs the unit-tests tagged short
    buildFlagsArray+="-short"
    echo "hi"

    # requires networking
    substituteInPlace cmd/notary-signer/main_test.go \
      --replace "TestSetupCryptoServicesRethinkDBStoreConnectionFails" "SkipSetupCryptoServicesRethinkDBStoreConnectionFails"

    # cirtDir fixes the certificate resolution in the test
    substituteInPlace trustmanager/remoteks/client_test.go \
      --replace "certDir := getCertsDir(t)" "certDir := \"$PWD/fixtures\""
  '';

  meta = with lib; {
    description = "A project that allows anyone to have trust over arbitrary collections of data";
    longDescription = ''
      The Notary project comprises a server and a client for running and
      interacting with trusted collections. See the service architecture
      documentation for more information.

      Notary aims to make the internet more secure by making it easy for people
      to publish and verify content. We often rely on TLS to secure our
      communications with a web server which is inherently flawed, as any
      compromise of the server enables malicious content to be substituted for
      the legitimate content.

      With Notary, publishers can sign their content offline using keys kept
      highly secure. Once the publisher is ready to make the content available,
      they can push their signed trusted collection to a Notary Server.

      Consumers, having acquired the publisher's public key through a secure
      channel, can then communicate with any notary server or (insecure) mirror,
      relying only on the publisher's key to determine the validity and
      integrity of the received content.
    '';
    license = licenses.asl20;
    homepage = "https://github.com/notaryproject/notary";
    maintainers = with maintainers; [ vdemeester ];
  };
}

```
