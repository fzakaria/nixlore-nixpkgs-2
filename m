From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jq: add configuration option to disable regex support
Date: Tue, 30 Mar 2021 15:16:37 +0000
Message-ID: <117895.rc604194304@nixpkgs.nixlore.dev>
In-Reply-To: <117895.rc604187334@nixpkgs.nixlore.dev>
References: <117895@nixpkgs.nixlore.dev> <117895.rc604187334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117895#discussion_r604194304
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jq/default.nix b/pkgs/development/tools/jq/default.nix
> @@ -1,26 +1,53 @@
> [...]
> +    hash = "sha256-CIE8vumQPGK+TFAncmpBijANpFALLTadOvkob0gVzro";
>    };
>  
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-tests-when-building-without-regex-supports.patch";
> +      url =
> +        "https://github.com/stedolan/jq/pull/2292/commits/f6a69a6e52b68a92b816a28eb20719a3d0cb51ae.patch";

Unless it is showstopper, I'd leave it as is. I prefer to have my code in such way that "nixfmt(x) = x".
