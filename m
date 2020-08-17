From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Introduce BuildFHSUserEnv with Bubblewrap as an alternative to chrootenv
Date: Mon, 17 Aug 2020 06:32:31 +0000
Message-ID: <94442.rc471257547@nixpkgs.nixlore.dev>
In-Reply-To: <94442@nixpkgs.nixlore.dev>
References: <94442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94442#discussion_r471257547
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv-bw/env.nix b/pkgs/build-support/build-fhs-userenv-bw/env.nix
> @@ -0,0 +1,167 @@
> [...]
> +    cp -rsHf ${staticUsrProfileTarget}/lib/* lib64/ && chmod u+w -R lib64/
> +
> +    # symlink 32-bit ld-linux.so
> +    ln -Ls ${staticUsrProfileTarget}/lib/32/ld-linux.so.2 lib/
> +  '';
> +
> +  setupLibDirs = if isTargetBuild then setupLibDirs_target
> +                                  else setupLibDirs_multi;

```suggestion
  setupLibDirs = if isTargetBuild then setupLibDirsTarget
                                  else setupLibDirsMulti;
```
