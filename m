From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] sphinx: 5.3.0 -> 7.0.1
Date: Tue, 25 Jul 2023 16:47:22 +0000
Message-ID: <244625.rc1273831820@nixpkgs.nixlore.dev>
In-Reply-To: <244625.rc1273734931@nixpkgs.nixlore.dev>
References: <244625@nixpkgs.nixlore.dev> <244625.rc1273734931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244625#discussion_r1273831820
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/setuptools-legacy-namespace-hook.sh b/pkgs/development/interpreters/python/hooks/setuptools-legacy-namespace-hook.sh
> @@ -0,0 +1,28 @@
> [...]
> +    # These files can cause subtle problems when used alongside packages that
> +    # use a more modern code path that no longer generates those files. See:
> +    #
> +    #   https://github.com/pypa/setuptools/discussions/3991
> +    #
> +    SETUPTOOLS_NSPKG_PTH_FILES="$(find "$out/lib" -type f -name '*-nspkg.pth')"
> +    if [[ -n "$SETUPTOOLS_NSPKG_PTH_FILES" ]]; then
> +      find "$out/lib" -type f -name '*-nspkg.pth' -delete

Calling `find` twice is less efficient, but I did it on purpose just in case the hook finds more than one `-nspkg.pth` file. The second `find` call handles deletion properly even if there are spaces in the file name. I can also limit the code to only deleting the first file found, or leave a better comment. What do you think?
