From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ryujinx & yuzu-{mainline,early-access}: bump
Date: Fri, 02 Apr 2021 20:20:06 +0000
Message-ID: <117995.rc606405004@nixpkgs.nixlore.dev>
In-Reply-To: <117995.rc604149336@nixpkgs.nixlore.dev>
References: <117995@nixpkgs.nixlore.dev> <117995.rc604149336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117995#discussion_r606405004
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/ryujinx/updater.sh b/pkgs/misc/emulators/ryujinx/updater.sh
> @@ -1,10 +1,32 @@
> [...]
>  deps_file="$(realpath "./deps.nix")"
>  
> +nix-prefetch-git https://github.com/ryujinx/ryujinx --quiet > repo_info
> +new_hash="$(cat repo_info | jq -r ".sha256")"
> +new_rev="$(cat repo_info | jq -r ".rev")"
> +rm repo_info
> +
> +new_version="$(curl -s https://ci.appveyor.com/api/projects/gdkchan/ryujinx/branch/master | grep -Po '"version":.*?[^\\]",' | sed  's/"version":"\(.*\)",/\1/')"

does something like this work?

```suggestion
new_version="$(
    curl -s https://ci.appveyor.com/api/projects/gdkchan/ryujinx/branch/master \
        | grep -Po '"version":.*?[^\\]",' \
        | sed  's/"version":"\(.*\)",/\1/'
    )"
```
