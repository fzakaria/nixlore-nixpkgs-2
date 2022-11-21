From: "znewman01" <znewman01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Mon, 21 Nov 2022 20:33:21 +0000
Message-ID: <201562.rc1028491551@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1028275358@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1028275358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1028491551
X-GitHub-Login: znewman01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery.nix b/nixos/modules/services/monitoring/osquery.nix
> @@ -0,0 +1,77 @@
> [...]
> +      after = [ "network.target" "syslog.service" ];
> +      description = "The osquery daemon";
> +      preStart = ''
> +        mkdir -p $(dirname ${escapeShellArg cfg.flagfile})
> +
> +        mkdir -p ${escapeShellArg (runtimeValue "logger_path" "/var/log/osquery") }
> +
> +        mkdir -p $(dirname ${escapeShellArg (runtimeValue "database_path" "/var/osquery/osquery.db")})

The reason I think `extraConfig` isn't appropriate here is basically just that we need to care about them during `preStart`. We could try to pull them out of `extraConfig`, but at that point we should just have first-class config options for these.
