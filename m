From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Tue, 03 May 2022 21:34:43 +0000
Message-ID: <167249.rc864279130@nixpkgs.nixlore.dev>
In-Reply-To: <167249.rc862347411@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev> <167249.rc862347411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#discussion_r864279130
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/whoogle-search.nix b/nixos/modules/services/networking/whoogle-search.nix
> @@ -0,0 +1,124 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      path = [ whoogle-search ];
> +
> +      preStart = ''
> +        mkdir -m 0750 -p ${cfg.dataDir}
> +        cp -r ${whoogle-search}/${pkgs.python3.sitePackages}/app/static_runtime ${cfg.dataDir}/static
> +        chown -R ${cfg.user}:${cfg.group} ${cfg.dataDir}
> +      '';

I have removed the `mkdir` and `chown`, but it seems I still need to chmod the `${cfg.dataDir}/static/build` directory. The whoogle-search will generate the session static files into this directory during its runtime.

The `${cfg.dataDir}/` must be also writable to create the `session` dir which is also created by whoogle-search at runtime. This is done using the `StateDirectoryMode` set to `0750`.

> Also... are we absolutely sure the `cp` is required here? Is there no other way to satisfy the software by specifying the path through environment variables, patching, etc...? If not, use `ln -fs` instead of `cp`.

I have tried various tweaks to [environment variables](https://github.com/benbusby/whoogle-search/blob/main/app/__init__.py#L42=) (mostly by changing the `STATIC_FOLDER` and `CONFIG_VOLUME`). I also tried patching the behavior of [`BUILD_FOLDER`](https://github.com/benbusby/whoogle-search/blob/main/app/__init__.py#L45=) variable but it seems that's not possible to easily change the code to serve the static files from the directory which is not **under** the `APP_ROOT`. That's why I am doing following symlink hack:

```
$ ls -alh /nix/store/9vg354zwx3m36l72d2r7p6al2k9m5d5g-whoogle-search-0.7.2/lib/python3.9/site-packages/app/static
lrwxrwxrwx 1 root root 30 Jan  1  1970 /nix/store/9vg354zwx3m36l72d2r7p6al2k9m5d5g-whoogle-search-0.7.2/lib/python3.9/site-packages/app/static -> /var/lib/whoogle-search/static
```

Of course, there might be a better solution to this problem.

Thank you for your comments and hints! I really appreciate it!
