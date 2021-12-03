From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/consul: update deprecated setting
Date: Fri, 03 Dec 2021 12:56:35 +0000
Message-ID: <148389.rc761911305@nixpkgs.nixlore.dev>
In-Reply-To: <148389.patch.8e92c6c51019@nixpkgs.nixlore.dev>
References: <148389@nixpkgs.nixlore.dev> <148389.patch.8e92c6c51019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148389#discussion_r761911305
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/consul.nix b/nixos/modules/services/networking/consul.nix
> @@ -8,7 +8,12 @@ let
> [...]
>    configOptions = {
>      data_dir = dataDir;
> -    ui = cfg.webUi;
> +    ui_config = {
> +      enabled = cfg.webUi;
> +    };
> +    telemetry = {
> +      "disable_compat_1.9" = true;

It might be better to stick with the upstream default here; I'd expect they will turn it off automatically in the next version.
