From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-commander: unstable-2021-08-05 -> 2.37.3
Date: Sat, 18 Jun 2022 14:54:12 +0000
Message-ID: <176473.rc900951120@nixpkgs.nixlore.dev>
In-Reply-To: <176473.rc900456944@nixpkgs.nixlore.dev>
References: <176473@nixpkgs.nixlore.dev> <176473.rc900456944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176473#discussion_r900951120
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix b/pkgs/applications/networking/instant-messengers/matrix-commander/default.nix
> @@ -1,38 +1,63 @@
> [...]
> +      -e '/asyncio/d' \
> +      -e '/datetime/d' \
> +      setup.cfg requirements.txt
>  
> -    runHook postInstall
> +    # Dependencies not correctly detected
> +    sed -i \
> +      -e '/dbus-python/d' \

It's listed as `dbus-python` in
https://github.com/8go/matrix-commander/blob/7cd410247d64a9b202e2f01c4375339b07ef80ab/requirements.txt#L6
and
https://github.com/8go/matrix-commander/blob/7cd410247d64a9b202e2f01c4375339b07ef80ab/setup.cfg#L37

I tried adding both `dbus` and `dbus-python` as build inputs, but this results in the following error (when not using `sed` to remove it from `requirements.txt`):

```
Executing pipInstallPhase
/build/source/dist /build/source
Processing ./matrix_commander-2.37.3-py3-none-any.whl
Requirement already satisfied: python-magic in /nix/store/l19ka7yqf5cvb38vnb2h7ivh36lgwz85-python3.9-python-magic-0.4.26/lib/python3.9/site-packages (from matrix-commander==2.37.3) (0.4.26)
Requirement already satisfied: markdown in /nix/store/fkr0fvyd9vh0fddp0cxmlf0ziqji9pb1-python3.9-markdown-3.3.7/lib/python3.9/site-packages (from matrix-commander==2.37.3) (3.3.7)
ERROR: Could not find a version that satisfies the requirement dbus-python (from matrix-commander) (from versions: none)
ERROR: No matching distribution found for dbus-python
```
