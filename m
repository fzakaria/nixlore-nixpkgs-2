From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.unittestCheckHook: init
Date: Thu, 11 Aug 2022 18:46:48 +0000
Message-ID: <185430.rc943817703@nixpkgs.nixlore.dev>
In-Reply-To: <185430.rc943257522@nixpkgs.nixlore.dev>
References: <185430@nixpkgs.nixlore.dev> <185430.rc943257522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185430#discussion_r943817703
X-GitHub-Login: mweinelt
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

Hrm, let's keep it consistent within Python and have the architecture team hash things out. There's at least also buildFlagsArray and configureFlagsArray out there. We can always bulk-substitute it later.
