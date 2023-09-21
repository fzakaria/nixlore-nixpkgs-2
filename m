From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus: fix blackbox exporter
Date: Thu, 21 Sep 2023 08:51:00 +0000
Message-ID: <256421.rc1332710075@nixpkgs.nixlore.dev>
In-Reply-To: <256421.rc1332554836@nixpkgs.nixlore.dev>
References: <256421@nixpkgs.nixlore.dev> <256421.rc1332554836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256421#discussion_r1332710075
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/blackbox.nix b/nixos/modules/services/monitoring/prometheus/exporters/blackbox.nix
> @@ -21,7 +21,7 @@ let
>        throw
>        "${logPrefix}: configuration file must not reside within /tmp - it won't be visible to the systemd service."
>      else
> -      true;
> +      file;

Yeah, the check does seem weird. I did not look into it in close detail, mostly just wanted to get this fixed; might send a follow-up PR to (partially) rewrite the module.
