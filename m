From: "spectre256" <spectre256@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catppuccin-plymouth: init at unstable-2022-12-10
Date: Fri, 19 May 2023 15:59:36 +0000
Message-ID: <232651.rc1199125220@nixpkgs.nixlore.dev>
In-Reply-To: <232651.rc1198556530@nixpkgs.nixlore.dev>
References: <232651@nixpkgs.nixlore.dev> <232651.rc1198556530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232651#discussion_r1199125220
X-GitHub-Login: spectre256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin-plymouth/default.nix b/pkgs/data/themes/catppuccin-plymouth/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, lib, fetchFromGitHub, variant ? "macchiato" }:
> +
> +assert lib.assertMsg

Hello! Thanks for your feedback. I'm working on implementing your other suggestions now. I thought about using `lib.checkListOfEnum`, but it didn't seem like the best option considering I'm only allowing a single variant to be chosen. I could implement it as follows:

```nix
let
  pname = "catppuccin-plymouth";
  validVariants = [ "latte" "frappe" "macchiato" "mocha" ];
in
lib.checkListOfEnum "${pname}: color variant" validVariants [ variant ]
```

Would this be preferable?
