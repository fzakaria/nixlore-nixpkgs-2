From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Introduce BuildFHSUserEnv with Bubblewrap as an alternative to chrootenv
Date: Mon, 17 Aug 2020 06:32:15 +0000
Message-ID: <94442.rc471257474@nixpkgs.nixlore.dev>
In-Reply-To: <94442@nixpkgs.nixlore.dev>
References: <94442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94442#discussion_r471257474
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv-bw/env.nix b/pkgs/build-support/build-fhs-userenv-bw/env.nix
> @@ -0,0 +1,167 @@
> [...]
> +  setupLibDirs_target = ''
> +    # link content of targetPaths
> +    cp -rsHf ${staticUsrProfileTarget}/lib lib
> +    ln -s lib lib${if is64Bit then "64" else "32"}
> +  '';
> +
> +  # setup /lib, /lib32 and /lib64
> +  setupLibDirs_multi = ''

```suggestion
  setupLibDirsMulti = ''
```
