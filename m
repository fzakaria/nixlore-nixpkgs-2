From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.installApplication + unpkg + unxar: init
Date: Tue, 30 Nov 2021 19:54:37 +0000
Message-ID: <147567.rc759612714@nixpkgs.nixlore.dev>
In-Reply-To: <147567.patch.f574e3e2a81c@nixpkgs.nixlore.dev>
References: <147567@nixpkgs.nixlore.dev> <147567.patch.f574e3e2a81c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147567#discussion_r759612714
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/unpkg/setup-hook.sh b/pkgs/tools/archivers/unpkg/setup-hook.sh
> @@ -0,0 +1,11 @@
> [...]
> +  if ! [[ "${curSrc}" =~ \.pkg$ ]]; then return 1; fi
> +  xar --dump-header -f "${curSrc}" | grep -q "^magic:\s\+[0-9a-z]\+\s\+(OK)$"
> +  [ $? -ne 0 ] && return 1
> +  xar -tf "${curSrc}" | grep -q "/Payload$"
> +  dir="$(mktemp -d)"
> +  xar -xf "${curSrc}" -C "${dir}"
> +  zcat ${dir}/*/Payload | cpio -idm --no-absolute-filenames
> +  rm -rf --preserve-root "${dir}"

```suggestion
  rm -rf "$dir"
```
This should be the default and also mktemp should never output /.
