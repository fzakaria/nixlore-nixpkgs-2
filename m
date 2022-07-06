From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: init at 0.103.0
Date: Wed, 06 Jul 2022 12:35:14 +0000
Message-ID: <179335.rc914784662@nixpkgs.nixlore.dev>
In-Reply-To: <179335.rc914583083@nixpkgs.nixlore.dev>
References: <179335@nixpkgs.nixlore.dev> <179335.rc914583083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179335#discussion_r914784662
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/semgrep/default.nix b/pkgs/tools/security/semgrep/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    rm -r ./src/semgrep/{lang,semgrep_interfaces}
> +    # link submodule dependencies
> +    ln -s ${common.langsSrc}/ ./src/semgrep/lang
> +    ln -s ${common.interfacesSrc}/ ./src/semgrep/semgrep_interfaces
> +  '';
> +
> +  # tests have some 'addopts' thing pytest doesn't like
> +  doCheck = false;

so I managed to get whatever was causing the issue in 0.100.0 working but 0.103.0 added a new value that does depend on a plugin `pytest-split` which we dont have so rather than packaging that I just dropped it from the config file

I also skip e2e tests by removing them from the config file since `disabledTestPaths` was getting set but just did nothing
