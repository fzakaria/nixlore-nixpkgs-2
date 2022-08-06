From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.unittestCheckHook: init
Date: Sat, 06 Aug 2022 17:47:12 +0000
Message-ID: <185430.rc939555595@nixpkgs.nixlore.dev>
In-Reply-To: <185430.patch.e8fbb38a5138@nixpkgs.nixlore.dev>
References: <185430@nixpkgs.nixlore.dev> <185430.patch.e8fbb38a5138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185430#discussion_r939555595
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
> @@ -0,0 +1,29 @@
> +# Setup hook for unittest.
> +echo "Sourcing unittest-check-hook"
> +
> +unittestCheckPhase() {
> +    echo "Executing unittestCheckPhase"
> +    runHook preCheck
> +
> +    eval "@pythonCheckInterpreter@ -m unittest discover $unittestFlags"

I'm not sure if this is the best way to do things.

The issue that I ran into was that if I did `python -m unittest discover "${unittestFlags[@]}"`, a flags value of `[ "-s" "tests" ]` would expand to a single argument, `-s tests`, which `argparse` (which `unittest` uses) would parse as the value for the `-s` argument being ` tests` (with a space).
