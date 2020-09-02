From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Restructure acme module
Date: Wed, 02 Sep 2020 16:19:12 +0000
Message-ID: <91121.rc482197626@nixpkgs.nixlore.dev>
In-Reply-To: <91121.patch.61dbf4bf8950@nixpkgs.nixlore.dev>
References: <91121@nixpkgs.nixlore.dev> <91121.patch.61dbf4bf8950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91121#discussion_r482197626
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
> @@ -767,5 +774,31 @@ in
> [...]
> +      # Block reloading if not all certs exist yet.
> +      # Happens when config changes add new vhosts/certs.
> +      unitConfig.ConditionPathExists = map (certName: certs.${certName}.directory + "/fullchain.pem") dependentCertNames;
> +      serviceConfig = {
> +        Type = "oneshot";
> +        TimeoutSec = 60;
> +        ExecCondition = "/run/current-system/systemd/bin/systemctl -q is-active httpd.service";
> +        ExecStartPre = "${pkg}/bin/apachectl -f ${httpdConf} -t";

Same question as before: why use `apachectl` instead of `httpd` here?
