From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3.pkgs.scipy: 1.10.1 -> 1.11.1 & more
Date: Thu, 13 Jul 2023 14:28:18 +0000
Message-ID: <239969.rc1262646759@nixpkgs.nixlore.dev>
In-Reply-To: <239969.rc1261452673@nixpkgs.nixlore.dev>
References: <239969@nixpkgs.nixlore.dev> <239969.rc1261452673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239969#discussion_r1262646759
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pypa-build-hook.sh b/pkgs/development/interpreters/python/hooks/pypa-build-hook.sh
> @@ -0,0 +1,19 @@
> [...]
> +echo "Sourcing pypa-build-hook"
> +
> +pypaBuildPhase() {
> +    echo "Executing pypaBuildPhase"
> +    runHook preBuild
> +
> +    echo "Creating a wheel..."
> +    @pythonInterpreter@ -m build --no-isolation --outdir dist/ $pypaBuildFlags

Isn't `pypaBuildFlags` a space separated list of arguments for `-m build`, that would collapse into a single argument if it were quoted?
