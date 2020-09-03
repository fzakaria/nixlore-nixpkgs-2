From: "elseym" <elseym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] unifi-poller: add service and prometheus-exporter
Date: Thu, 03 Sep 2020 17:17:08 +0000
Message-ID: <96830.rc483135745@nixpkgs.nixlore.dev>
In-Reply-To: <96830.rc483033732@nixpkgs.nixlore.dev>
References: <96830@nixpkgs.nixlore.dev> <96830.rc483033732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96830#discussion_r483135745
X-GitHub-Login: elseym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/prometheus-exporters.nix b/nixos/tests/prometheus-exporters.nix
> @@ -646,24 +661,27 @@ let
> [...]
> -    ${exporter}.start()
> +    ${nodeName}.start()
>      ${concatStringsSep "\n" (map (line:
>        if (builtins.substring 0 1 line == " " || builtins.substring 0 1 line == ")")
>        then line
> -      else "${exporter}.${line}"
> +      else "${nodeName}.${line}"
>      ) (splitString "\n" (removeSuffix "\n" testConfig.exporterTest)))}

i agree, but i think refactoring this and all the affected tests should be done in a separate pr.
