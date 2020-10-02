From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dnscrypt-proxy2: harden and improve service
Date: Fri, 02 Oct 2020 04:01:24 +0000
Message-ID: <99039.rc498609973@nixpkgs.nixlore.dev>
In-Reply-To: <99039.rc496311950@nixpkgs.nixlore.dev>
References: <99039@nixpkgs.nixlore.dev> <99039.rc496311950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99039#discussion_r498609973
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/dnscrypt-proxy2.nix b/nixos/modules/services/networking/dnscrypt-proxy2.nix
> @@ -49,13 +49,54 @@ in
> [...]
> +        SystemCallArchitectures = "native";
> +        SystemCallFilter = [
> +          "@system-service"
> +          "@chown"
> +          "~@resources"
> +          "@privileged"
> +        ];
> +        restartTriggers = [

I've dropped it. Thanks :+1:
