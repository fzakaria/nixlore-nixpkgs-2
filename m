From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.unittestCheckHook: init
Date: Thu, 11 Aug 2022 16:28:23 +0000
Message-ID: <185430.rc943683290@nixpkgs.nixlore.dev>
In-Reply-To: <185430.rc943257522@nixpkgs.nixlore.dev>
References: <185430@nixpkgs.nixlore.dev> <185430.rc943257522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185430#discussion_r943683290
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

I originally used that name, but then dropped it because `pytestCheckHook` was only using it so it could use the variable name `pytestFlags`, I guess I should switch it back if just for consistency like you said? ~~(A  bunch of other hooks don't use the array suffix, but that's a whole other issue...)~~
