From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] owofetch: init at 0.3.1
Date: Sun, 02 Oct 2022 15:28:58 +0000
Message-ID: <194070.rc985255859@nixpkgs.nixlore.dev>
In-Reply-To: <194070.patch.ace9a4895445@nixpkgs.nixlore.dev>
References: <194070@nixpkgs.nixlore.dev> <194070.patch.ace9a4895445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194070#discussion_r985255859
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/owofetch/default.nix b/pkgs/tools/misc/owofetch/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "netthier";
> +    repo = "owofetch-rs";
> +    rev = "v${version}";
> +    sha256 = "sha256-I8mzOUvm72KLLBumpgn9gNyx9FKvUrB4ze1iM1+OA18=";
> +  };
> +
> +  cargoSha256 = "sha256-Rd3pMWAnNdUalDc/f1019Tiyn73JukV3K7rrXOf/INk=";

Hm, I tried to build this and got a hash mismatch, does this build for you?

```
error: hash mismatch in fixed-output derivation '/nix/store/wny079ma72sn6cbhibsdvh24b7mmhrwc-owofetch-0.3.1-vendor.tar.gz.drv':
         specified: sha256-Rd3pMWAnNdUalDc/f1019Tiyn73JukV3K7rrXOf/INk=
            got:    sha256-rfN4QERs1H1G7ZZim//78vlxbYfU4Cx7SYYUz/QLKeU=
```
