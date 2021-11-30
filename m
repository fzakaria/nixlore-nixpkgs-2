From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/tools: use pname&version instead of name
Date: Tue, 30 Nov 2021 20:03:51 +0000
Message-ID: <147917.rc759619290@nixpkgs.nixlore.dev>
In-Reply-To: <147917.patch.22dffe27f394@nixpkgs.nixlore.dev>
References: <147917@nixpkgs.nixlore.dev> <147917.patch.22dffe27f394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147917#discussion_r759619290
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/heimdall/default.nix b/pkgs/tools/misc/heimdall/default.nix
> @@ -2,10 +2,9 @@
> [...]
>  }:
>  
> -let version = "1.4.2"; in
> -
> -mkDerivation {
> -  name = "heimdall-${if enableGUI then "gui-" else ""}${version}";
> +mkDerivation rec {
> +  pname = "heimdall${if enableGUI then "-gui" else ""}";

Could use lib.optionalString but not important.
