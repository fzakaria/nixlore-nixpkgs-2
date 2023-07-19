From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pc: init at 0.4
Date: Wed, 19 Jul 2023 01:47:16 +0000
Message-ID: <244234.rc1267448159@nixpkgs.nixlore.dev>
In-Reply-To: <244234.patch.62c8209b5389@nixpkgs.nixlore.dev>
References: <244234@nixpkgs.nixlore.dev> <244234.patch.62c8209b5389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244234#discussion_r1267448159
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pc/default.nix b/pkgs/tools/misc/pc/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "pc";
> +  version = "0.4";
> +
> +  src = fetchFromSourcehut {
> +    owner = "~ft";
> +    repo = "pc";
> +    rev = "0.4";

```suggestion
    rev = finalAttrs.version;
```
Please use a variable here since we'll forget to update it.
