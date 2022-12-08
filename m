From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/doc: render option values using `lib.generators.toPretty`
Date: Thu, 08 Dec 2022 00:21:52 +0000
Message-ID: <199363.rc1042805203@nixpkgs.nixlore.dev>
In-Reply-To: <199363.patch.16bf4f1db010@nixpkgs.nixlore.dev>
References: <199363@nixpkgs.nixlore.dev> <199363.patch.16bf4f1db010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199363#discussion_r1042805203
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/asf.nix b/nixos/modules/services/games/asf.nix
> @@ -44,19 +44,19 @@ in
>        type = types.submodule {
>          options = {
>            enable = mkEnableOption
> -            (lib.mdDoc "Wheter to start the web-ui. This is the preferred way of configuring things such as the steam guard token");
> +            (lib.mdDoc "Whether to start the web-ui. This is the preferred way of configuring things such as the steam guard token");

`mkEnableOption` munges text as `Whether to enable ${txt}.`, better to set an empty string and replace the description entirely
