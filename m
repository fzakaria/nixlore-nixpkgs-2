From: "f2k1de" <f2k1de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] graylog: init at 4.0.8, 4.3.9, 5.0.2
Date: Fri, 07 Apr 2023 21:33:37 +0000
Message-ID: <197524.rc1160977896@nixpkgs.nixlore.dev>
In-Reply-To: <197524.rc1131859668@nixpkgs.nixlore.dev>
References: <197524@nixpkgs.nixlore.dev> <197524.rc1131859668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197524#discussion_r1160977896
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7891,7 +7891,16 @@ with pkgs;
>  
>    grails = callPackage ../development/web/grails { jdk = null; };
>  
> -  graylog = callPackage ../tools/misc/graylog { };
> +  graylog =  hiPrio graylog-3_3;

But in this case it would break installations of 3.3 users if we directly would go to version 5: https://docs.graylog.org/docs/upgrade-path
