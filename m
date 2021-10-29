From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytest-check-hook.sh: delete pytest bytecode after install
Date: Fri, 29 Oct 2021 15:34:50 +0000
Message-ID: <140179.rc739335389@nixpkgs.nixlore.dev>
In-Reply-To: <140179@nixpkgs.nixlore.dev>
References: <140179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140179#discussion_r739335389
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/pytest-remove-bytecode-hook.sh b/pkgs/development/interpreters/python/hooks/pytest-remove-bytecode-hook.sh
> @@ -0,0 +1,25 @@
> [...]
> +# - files are not needed after tests are finished
> +
> +pytestRemoveBytecodePhase () {
> +    echo "Executing pytestRemoveBytecodePhase"
> +
> +    # python 3, pytest-6.x suffix is defined at:
> +    #    https://github.com/pytest-dev/pytest/blob/6.2.5/src/_pytest/assertion/rewrite.py#L51-L53
> +    find "$out" -name "*-pytest-*.py[co]" -delete

Does it make any difference if we combine the two finds performance wise?
