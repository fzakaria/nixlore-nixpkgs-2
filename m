From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Apache HTTPD module - structrured configuration
Date: Sun, 04 Apr 2021 12:06:25 +0000
Message-ID: <118437.rc606792241@nixpkgs.nixlore.dev>
In-Reply-To: <118437.rc606718010@nixpkgs.nixlore.dev>
References: <118437@nixpkgs.nixlore.dev> <118437.rc606718010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118437#discussion_r606792241
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd2/default.nix b/nixos/modules/services/web-servers/apache-httpd2/default.nix
> @@ -0,0 +1,123 @@
> [...]
> +                  ${pkgs.util-linux}/bin/ipcrm -s $i
> +                done
> +            '';
> +
> +          serviceConfig = {
> +            ExecStart = "${pkg}/bin/httpd -f ${httpdConf}";
> +            ExecStop = "${pkg}/bin/httpd -f ${httpdConf} -k graceful-stop";
> +            ExecReload = "${pkg}/bin/httpd -f ${httpdConf} -k graceful";

The existing module is very old and doesn't follow modern conventions. If you're entirely rewriting then feel free to abandon older style if out of date.
