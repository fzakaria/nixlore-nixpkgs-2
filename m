From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] CLOSED shavee: init at 0.5.1
Date: Fri, 10 Mar 2023 18:49:54 +0000
Message-ID: <220515.rc1132760378@nixpkgs.nixlore.dev>
In-Reply-To: <220515.rc1132704624@nixpkgs.nixlore.dev>
References: <220515@nixpkgs.nixlore.dev> <220515.rc1132704624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220515#discussion_r1132760378
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/shavee/default.nix b/pkgs/applications/misc/shavee/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +      libiconv
> +      linux-pam
> +      openssl
> +      openssl.dev
> +
> +  ];
> +
> +  buildPhase = ''

not sure what you mean.

```nix
{ lib
, rustPlatform
, fetchFromGitHub
, pkg-config
, openssl
, zlib
, pam
}:

rustPlatform.buildRustPackage rec {
  pname = "shavee";
  version = "0.5.1";

  src = fetchFromGitHub {
    owner = "ashuio";
    repo = "shavee";
    rev = "v${version}";
    hash = "sha256-41wJ3QBZdmCl7v/6JetXhzH2zF7tsKYMKZY1cKhByX8=";
  };

  cargoHash = "sha256-iNGn5KknSNgazFSu6Nur7AkKVb6qKMxuFwTdCz5djWU=";

  nativeBuildInputs = [
    pkg-config
  ];

  buildInputs = [
    openssl
    zlib
    pam
  ];

  # these tests require network access
  checkFlags = [
    "--skip=filehash::tests::remote_file_hash"
    "--skip=filehash::tests::get_filehash_unit_test"
  ];

  meta = with lib; {
    description = "shavee is a Program to automatically decrypt and mount ZFS datasets using Yubikey HMAC as 2FA or any File on USB/SFTP/HTTPS drive with support for PAM to auto mount home directories";
    homepage = "https://github.com/ashuio/shavee";
    license = licenses.mit;
    platforms = platforms.linux;
    maintainers = with maintainers; [ ];
  };
}
```
appears to build fine for me.
