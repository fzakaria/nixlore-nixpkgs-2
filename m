From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging] python3Packages.jaraco*: fix namespace issues, fix ceph
Date: Sat, 21 Nov 2020 19:23:26 +0000
Message-ID: <104405.rc528232926@nixpkgs.nixlore.dev>
In-Reply-To: <104405.rc528192428@nixpkgs.nixlore.dev>
References: <104405@nixpkgs.nixlore.dev> <104405.rc528192428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104405#discussion_r528232926
X-GitHub-Login: aij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/python-namespaces-hook.sh b/pkgs/development/interpreters/python/hooks/python-namespaces-hook.sh
> @@ -17,16 +17,19 @@ pythonNamespacesHook() {
> [...]
> -                echo "Removing $pycachePath"
> -                rm "$pycachePath"
> +            if [ -d "$pycachePath" ]; then
> +                # can be interpreter specific. E.g. __init__.cpython-38.pyc
> +                for f in $(@findutils@/bin/find $pycachePath -name '__init__*'); do
> +                    echo "Removing $f"
> +                    rm "$f"
> +                done

Yes, though unprivileged users may not have much of a choice. Though anyone with a space in the name of their home directory must have a real BOFH. :laughing: 

The other way this could break is if somehow something other than a valid python module ended up under a `__pycache__` directory, which also seems pretty unlikely.

Anyway, it seems like a very minor issue at worst. The only reason I brought it up is that the surrounding code is careful to properly quote filenames. :shrug:
