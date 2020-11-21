From: "aij" <aij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [staging] python3Packages.jaraco*: fix namespace issues, fix ceph
Date: Sat, 21 Nov 2020 12:45:05 +0000
Message-ID: <104405.rc528192428@nixpkgs.nixlore.dev>
In-Reply-To: <104405.patch.e35421db41c2@nixpkgs.nixlore.dev>
References: <104405@nixpkgs.nixlore.dev> <104405.patch.e35421db41c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104405#discussion_r528192428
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

Perhaps

```suggestion
                $(@findutils@/bin/find $pycachePath -name '__init__*' -print0 | xargs -0 rm -v

```

Another option would be to use
```
                    -exec echo Removing '{}' ';' \
                    -exec rm '{}' ';'
```

The only way I can think of that it would matter is if someone has spaces (or other whitespace) in their `NIX_STORE_DIR` which I suspect we wouldn't handle correctly in general.
