From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Thu, 15 Oct 2020 09:49:00 +0000
Message-ID: <91121.rc505410235@nixpkgs.nixlore.dev>
In-Reply-To: <91121.rc505299488@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev> <91121.rc505299488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#discussion_r505410235
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/acme/server/snakeoil-certs.nix b/nixos/tests/common/acme/server/snakeoil-certs.nix
> @@ -1,172 +1,37 @@
> [...]
> -    qQqdgvxZ9MNwwMv9QVDZEnaaew3/oWOSmQGAai4hrc7gLMLJmIxzgfd5P6Dr06e4
> -    2zwsMuI8Qh/IDqu/CfmFYvaua0FEeyAtpoID9Y/KPM7fu9bJuxjZ6kqLVFkEi9nF
> -    /rCMchcSA8N2z/vLPabpNotO7OYH3VD7aQGTfCL82dMlp1vwZ39S3Z1TFLLh3MZ+
> -    BYcAv8kUvCV6kIdPAXvJRSQOJUlJRV7XiI2mwugdDzMx69wQ0Zc1e4WyGfiSiVYm
> -    ckSJ/EkxuwT/ZYLqCAKSFGMlFhad9g1Zyvd67XgfZq5p0pJTtGxtn5j8QHy6PM6m
> -    NbjvWnP8lDU8j2l3eSG58S14iGs=
> -    -----END CERTIFICATE-----
> -  '';

The issue is that the CA certs are [copied](https://github.com/NixOS/nixpkgs/blob/6084c2e8749717c481a627ae76fc5871c2320ece/nixos/modules/security/ca.nix#L13-L21), so while your machine might have `test-certs` version A, it might use `ca-certificates.crt` built (or in this case substituted) using `test-certs` version B.

**edit:** To illustrate this a bit better, consider this situation:

local store:
  * `/nix/store/1234-test-certs` - hash: abcd9876

remote store:

  * `/nix/store/1234-test-certs` - hash: dcba9182
  * `/nix/store/5678-ca-certificates.crt`

So if you're going to build the test, you substitute `/nix/store/5678-ca-certificates.crt` from the remote store and thus get the **CA certificate** from the `test-certs` derivation with content hash `dcba9182` while the test is actually generating the **server certificates** from `abcd9876`.
