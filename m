From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging] python3Packages.jaraco*: fix namespace issues, fix ceph
Date: Sat, 21 Nov 2020 00:01:01 +0000
Message-ID: <104405.rc528031534@nixpkgs.nixlore.dev>
In-Reply-To: <104405.rc528028885@nixpkgs.nixlore.dev>
References: <104405@nixpkgs.nixlore.dev> <104405.rc528028885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104405#discussion_r528031534
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-namespaces-hook.sh b/pkgs/development/interpreters/python/hooks/python-namespaces-hook.sh
> @@ -17,16 +17,19 @@ pythonNamespacesHook() {
> [...]
>              fi
>  
> -            if [ -f "$pycachePath" ]; then
> -                echo "Removing $pycachePath"
> -                rm "$pycachePath"
> +            if [ -d "$pycachePath" ]; then
> +                # can be interpreter specific. E.g. __init__.cpython-38.pyc
> +                for f in $(@findutils@/bin/find $pycachePath -name '__init__*'); do

I don't believe so, since nix wont introduce them, and python modules don't allow spaces
