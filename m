From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] logstash: Use jre11 instead of unsupported jre15 default
Date: Fri, 19 Mar 2021 16:43:42 +0000
Message-ID: <116936.rc597826095@nixpkgs.nixlore.dev>
In-Reply-To: <116936.rc597815269@nixpkgs.nixlore.dev>
References: <116936@nixpkgs.nixlore.dev> <116936.rc597815269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116936#discussion_r597826095
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/logstash/6.x.nix b/pkgs/tools/misc/logstash/6.x.nix
> @@ -3,10 +3,14 @@
> [...]
> +, jdk11_headless
>  }:
>  
>  with lib;
> +let
> +  # https://www.elastic.co/support/matrix#logstash-and-jvm
> +  jre = jdk11_headless;
> +in

Right. I guess that would be easier to override.
