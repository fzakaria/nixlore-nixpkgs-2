From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: get rid of `with lib;` and friends
Date: Sat, 14 Jan 2023 03:08:47 +0000
Message-ID: <209325.rc1070205064@nixpkgs.nixlore.dev>
In-Reply-To: <209325.rc1069397682@nixpkgs.nixlore.dev>
References: <209325@nixpkgs.nixlore.dev> <209325.rc1069397682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209325#discussion_r1070205064
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/n8n.nix b/nixos/tests/n8n.nix
> @@ -1,13 +1,13 @@
> [...]
>    port = 5678;
>  in
>  {
>    name = "n8n";
> -  meta.maintainers = with maintainers; [ freezeboy k900 ];
> +  meta.maintainers = builtins.attrValues {
> +    inherit (lib.maintainers) freezeboy k900;
> +  };

Beginners mostly copy and paste examples. Many of them still tops `with lib;` without knowing why - ans this is demonstrated by the use of `lib.mdDoc`.
