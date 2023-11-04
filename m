From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supercronic: init at 0.2.27
Date: Sat, 04 Nov 2023 07:13:29 +0000
Message-ID: <216746.rc1382347331@nixpkgs.nixlore.dev>
In-Reply-To: <216746.rc1364571945@nixpkgs.nixlore.dev>
References: <216746@nixpkgs.nixlore.dev> <216746.rc1364571945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216746#discussion_r1382347331
X-GitHub-Login: doronbehar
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

> It's already present in `checkInputs`, but I still had to explicitly add it to the `PATH` to get the test to pass. Let me know if there's something I'm missing here.

I think this will work if you'd use `nativeCheckInputs` instead. A while ago, `mkDerivation` and other builders started supporting only `nativeCheckInputs` instead of `checkInputs`.
