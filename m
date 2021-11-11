From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: add an option for ExecCondition
Date: Thu, 11 Nov 2021 18:23:31 +0000
Message-ID: <142606.rc747724053@nixpkgs.nixlore.dev>
In-Reply-To: <142606.patch.2438bd9f6b9f@nixpkgs.nixlore.dev>
References: <142606@nixpkgs.nixlore.dev> <142606.patch.2438bd9f6b9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142606#discussion_r747724053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -294,6 +294,10 @@ let
>            { serviceConfig.ExecStopPost =
>                makeJobScript "${name}-post-stop" config.postStop;
>            })
> +        (mkIf (config.condition != "")
> +          { serviceConfig.ExecCondition =

Please sort this alphabetical.
