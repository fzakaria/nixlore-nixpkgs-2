From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.installApplication + unpkg + unxar: init
Date: Tue, 30 Nov 2021 18:58:12 +0000
Message-ID: <147567.rc759574192@nixpkgs.nixlore.dev>
In-Reply-To: <147567.patch.59b9a1bf9511@nixpkgs.nixlore.dev>
References: <147567@nixpkgs.nixlore.dev> <147567.patch.59b9a1bf9511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147567#discussion_r759574192
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/unxar/setup-hook.sh b/pkgs/tools/archivers/unxar/setup-hook.sh
> @@ -0,0 +1,6 @@
> +unpackCmdHooks+=(_tryUnpackXar)
> +_tryUnpackXar() {
> +  xar --dump-header -f "${curSrc}" | grep -q "^magic:\s\+[0-9a-z]\+\s\+(OK)$"
> +  [ $? -ne 0 ] && return 1

Shouldn't set -e be set in the stdenv and this cleanly fail?

----

```suggestion
  xar --dump-header -f "${curSrc}" | grep -q "^magic:\s\+[0-9a-z]\+\s\+(OK)$"
  ret=$?
  [ $ret -ne 0 ] && return $ret
```
I think we should preserve the exit code.
