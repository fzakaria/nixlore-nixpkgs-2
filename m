From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] authelia: init at 4.37.5
Date: Fri, 03 Mar 2023 17:11:33 +0000
Message-ID: <180469.rc1124769247@nixpkgs.nixlore.dev>
In-Reply-To: <180469.rc1124648033@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev> <180469.rc1124648033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469#discussion_r1124769247
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/authelia.nix b/nixos/modules/services/web-servers/authelia.nix
> @@ -0,0 +1,181 @@
> [...]
> +
> +  config =
> +    let
> +      mkInstanceServiceConfig = instance: {
> +        description = "Authelia authentication and authorization server";
> +        wantedBy = [ "multi-user.target" ];
> +        after = [ "network.target" ];
> +        serviceConfig = {

Of course.
The upstream doesn't have any but I don't see why we can't add some

https://github.com/authelia/authelia/blob/master/authelia.service

I'll grab some items from other nixos modules with hardened services
