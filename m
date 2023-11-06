From: "NasaGeek" <NasaGeek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supercronic: init at 0.2.27
Date: Mon, 06 Nov 2023 21:55:49 +0000
Message-ID: <216746.rc1384072234@nixpkgs.nixlore.dev>
In-Reply-To: <216746.rc1364571945@nixpkgs.nixlore.dev>
References: <216746@nixpkgs.nixlore.dev> <216746.rc1364571945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216746#discussion_r1384072234
X-GitHub-Login: NasaGeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/supercronic/default.nix b/pkgs/tools/system/supercronic/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    # There are tests that set the shell to various paths
> +    substituteInPlace cron/cron_test.go --replace /bin/sh ${bash}/bin/sh
> +    substituteInPlace cron/cron_test.go --replace /bin/false ${coreutils}/bin/false
> +  '';
> +
> +  preCheck = ''
> +    # There's a test that tries to run python
> +    export PATH=${python3}/bin:$PATH

Yup that did the trick, thanks!
