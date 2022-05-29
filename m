From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wg-quick: added support for configuration files
Date: Sun, 29 May 2022 15:15:28 +0000
Message-ID: <171155.rc884286752@nixpkgs.nixlore.dev>
In-Reply-To: <171155.patch.8de1e9e2f88e@nixpkgs.nixlore.dev>
References: <171155@nixpkgs.nixlore.dev> <171155.patch.8de1e9e2f88e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171155#discussion_r884286752
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wg-quick.nix b/nixos/modules/services/networking/wg-quick.nix
> @@ -205,7 +217,7 @@ let
>    writeScriptFile = name: text: ((pkgs.writeShellScriptBin name text) + "/bin/${name}");
>  
>    generateUnit = name: values:
> -    assert assertMsg ((values.privateKey != null) != (values.privateKeyFile != null)) "Only one of privateKey or privateKeyFile may be set";
> +    assert assertMsg (values.configFile != null || ((values.privateKey != null) != (values.privateKeyFile != null))) "Only one of privateKey or privateKeyFile may be set";

Assert message should also mention `configFile`
