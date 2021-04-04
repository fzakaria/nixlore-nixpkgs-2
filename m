From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Apache HTTPD module - structrured configuration
Date: Sun, 04 Apr 2021 08:38:58 +0000
Message-ID: <118437.rc606768833@nixpkgs.nixlore.dev>
In-Reply-To: <118437.rc606718010@nixpkgs.nixlore.dev>
References: <118437@nixpkgs.nixlore.dev> <118437.rc606718010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118437#discussion_r606768833
X-GitHub-Login: MagicRB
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

the option itself is called `package` like it should be, `pkg` was copied from the existing implementation, I'm trying to keep the same style as the old one
