From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Wed, 02 Sep 2020 18:19:06 +0000
Message-ID: <91121.rc482273489@nixpkgs.nixlore.dev>
In-Reply-To: <91121.rc482194670@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev> <91121.rc482194670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#discussion_r482273489
X-GitHub-Login: m1cr0man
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

:confused: So, I tested this command line before I made the change because I thought it was a typo, and it didn't work (invalid arguments error)... But I just tested it again and it worked. I'll revert. Thanks for highlighting
