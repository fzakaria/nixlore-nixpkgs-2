From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Sat, 21 Aug 2021 10:55:15 +0000
Message-ID: <133537.rc693339746@nixpkgs.nixlore.dev>
In-Reply-To: <133537.patch.335a9083b02d@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.patch.335a9083b02d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r693339746
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/patch-ppd-files/patch-ppd-hook.sh b/pkgs/build-support/setup-hooks/patch-ppd-files/patch-ppd-hook.sh
> @@ -0,0 +1,202 @@
> [...]
> +              < ppds-to-patch
> +
> +        done
> +
> +        # create list of affected files
> +        xargs -0r  grep -lZF "$binnew"  < ppds  > patched-ppds  ||  true
> +
> +        >&2 printf 'patchPpdFileCommands: %s ppd file(s) patched with '"'%s'"'\n'  \

```suggestion
        echo 'patchPpdFileCommands: %s ppd file(s) patched with '"'%s'"''  \
```
