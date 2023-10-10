From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catppuccin: init at unstable-2023-10-09
Date: Tue, 10 Oct 2023 21:41:44 +0000
Message-ID: <260292.rc1353463607@nixpkgs.nixlore.dev>
In-Reply-To: <260292.patch.1e0f348818e4@nixpkgs.nixlore.dev>
References: <260292@nixpkgs.nixlore.dev> <260292.patch.1e0f348818e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260292#discussion_r1353463607
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/catppuccin/default.nix b/pkgs/data/themes/catppuccin/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +, themeList ? [ "bat" "bottom" "btop" "k9s" "lazygit" ]
> +}:
> +let
> +  pname = "catppuccin";
> +
> +  validAccents = [ "rosewater" "flamingo" "pink" "mauve" "red" "maroon" "peach" "yellow" "green" "teal" "sky" "sapphire" "blue" "lavender" ];
> +  validVariants = [ "latte" "frappe" "macchiato" "mocha" ];
> +  validThemes = [ "bat" "bottom" "btop" "k9s" "lazygit" ];

```suggestion
let
  validThemes = [ "bat" "bottom" "btop" "k9s" "lazygit" ];
in
{ fetchFromGitHub
, lib
, stdenvNoCC
, accent ? "blue"
, variant ? "macchiato"
, themeList ? validThemes
}:
let
  pname = "catppuccin";

  validAccents = [ "rosewater" "flamingo" "pink" "mauve" "red" "maroon" "peach" "yellow" "green" "teal" "sky" "sapphire" "blue" "lavender" ];
  validVariants = [ "latte" "frappe" "macchiato" "mocha" ];
```
