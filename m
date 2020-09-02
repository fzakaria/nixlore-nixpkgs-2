From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Wed, 02 Sep 2020 16:14:34 +0000
Message-ID: <91121.rc482194670@nixpkgs.nixlore.dev>
In-Reply-To: <91121.patch.61dbf4bf8950@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev> <91121.patch.61dbf4bf8950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#discussion_r482194670
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
> @@ -753,8 +760,8 @@ in
>  
>          serviceConfig = {
>            ExecStart = "@${pkg}/bin/httpd httpd -f ${httpdConf}";
> -          ExecStop = "${pkg}/bin/httpd -f ${httpdConf} -k graceful-stop";
> -          ExecReload = "${pkg}/bin/httpd -f ${httpdConf} -k graceful";

Why are you using `apachectl` (a wrapper around `httpd`) instead?
