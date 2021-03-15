From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maturinBuildHook: specify python interpreter
Date: Mon, 15 Mar 2021 03:54:23 +0000
Message-ID: <116001.rc594033510@nixpkgs.nixlore.dev>
In-Reply-To: <116001.rc592957524@nixpkgs.nixlore.dev>
References: <116001@nixpkgs.nixlore.dev> <116001.rc592957524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116001#discussion_r594033510
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/maturin-build-hook.sh b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
> @@ -19,6 +19,7 @@ maturinBuildHook() {
>          --target @rustTargetPlatformSpec@ \
>          --manylinux off \
>          --strip \
> +        --interpreter $(command -v python) \

> So, this will get messy if we use a substitution, because then the hook will depend on Python, and we need to rebuild the hook for each Python package set as well, resulting in a matrix of hooks. Not very nice.

Agreed. It seems like it's going to be tricky to both:

  (a) have this work for pypy and other alternative python interpreters, and;
  (b) not need to rebuild the hook for each Python package set.
  
Unfortunately my PR against maturin (https://github.com/PyO3/maturin/pull/471) did not get a lot of traction, and filing a bug against rustlang or qemu (it's _probably_ a qemu bug, but I'm just guessing) is daunting.


I suppose I can just change this PR to something ugly like
```
get_python() {
    for name in "pypy" "python"; do
        path=$(command -v "$name" || echo "")
        if [ -f "$path" ]; then
            echo $path;
            break
        fi
    done
}

...

maturin ... \
  --interpreter $(get_python)
```
