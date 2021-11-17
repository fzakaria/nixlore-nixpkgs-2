From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep: init at 0.73.0
Date: Wed, 17 Nov 2021 09:43:38 +0000
Message-ID: <141763.rc751065936@nixpkgs.nixlore.dev>
In-Reply-To: <141763.rc750377780@nixpkgs.nixlore.dev>
References: <141763@nixpkgs.nixlore.dev> <141763.rc750377780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141763#discussion_r751065936
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/semgrep/default.nix b/pkgs/development/tools/semgrep/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    url = "https://github.com/returntocorp/semgrep/releases/download/v${version}/semgrep-v${version}-ubuntu-16.04.tgz";
> +    sha256 = "sha256-TTQxChQ/daBCigQkWavCVrZ7BCeZArUH9Tenp7hgQaM=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin

They distribute static binaries.

It runs correctly when doing `nix run .#semgrep -- --help`
