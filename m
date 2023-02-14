From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] opensearch: init at 2.5.0
Date: Tue, 14 Feb 2023 14:59:01 +0000
Message-ID: <175000.rc1105939135@nixpkgs.nixlore.dev>
In-Reply-To: <175000.rc1100610398@nixpkgs.nixlore.dev>
References: <175000@nixpkgs.nixlore.dev> <175000.rc1100610398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175000#discussion_r1105939135
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/opensearch.nix b/nixos/modules/services/search/opensearch.nix
> @@ -0,0 +1,221 @@
> [...]
> +
> +        # Install plugins
> +        ln -sfT ${cfg.package}/lib ${cfg.dataDir}/lib
> +        ln -sfT ${cfg.package}/modules ${cfg.dataDir}/modules
> +
> +        # opensearch needs to create the opensearch.keystore in the config directory
> +        # so this directory needs to be writable.
> +        mkdir -m 0700 -p ${configDir}

When possible, it's better to use the `RuntimeDirectory`, `StateDirectory`, `CacheDirectory`, `LogsDirectory` and `ConfigurationDirectory` unit config options over using tmpfiles. The tmpfiles documentation even says so outright: https://www.freedesktop.org/software/systemd/man/tmpfiles.d.html#Description.
