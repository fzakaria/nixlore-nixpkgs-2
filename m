From: "jdbaldry" <jdbaldry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] osquery: re-init at 5.5.1
Date: Mon, 21 Nov 2022 20:12:13 +0000
Message-ID: <201562.rc1028475908@nixpkgs.nixlore.dev>
In-Reply-To: <201562.rc1028275358@nixpkgs.nixlore.dev>
References: <201562@nixpkgs.nixlore.dev> <201562.rc1028275358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201562#discussion_r1028475908
X-GitHub-Login: jdbaldry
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

Yeah, I know these were present in the original module and I have purposefully removed them because I was unsure about committing to maintaining options for all flags as describe in my earlier wall of text.

The old module had an `extraConfig` option for passing configuration that was not explicitly defined as modules options which I suppose we could adapt instead. It would need to facilitate passing both extra configuration file config and CLI options to make the software completely configurable. 

Let me know what you'd prefer given my explanation in my earlier comment. I'm absolutely up for changing this if you would prefer an subset of first class module options over the current interface.
