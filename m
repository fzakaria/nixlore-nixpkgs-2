From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] molecule: init at 5.1.0, python310Packages.molecule-plugins: init at 23.4.1
Date: Sat, 15 Jul 2023 10:57:30 +0000
Message-ID: <241313.c1636735458@nixpkgs.nixlore.dev>
In-Reply-To: <241313@nixpkgs.nixlore.dev>
References: <241313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241313#issuecomment-1636735458
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
molecule reset
Traceback (most recent call last):
  File "/nix/store/qrdxj46nz3s5f7wgzl6n4y124iy47lvk-python3.10-molecule-5.1.0/bin/.molecule-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/f0sfxf4yjc0xsylxxn0syrpmkb5wlq01-python3.10-click-8.1.3/lib/python3.10/site-packages/click/core.py", line 1130, in __call__
    return self.main(*args, **kwargs)
  File "/nix/store/f0sfxf4yjc0xsylxxn0syrpmkb5wlq01-python3.10-click-8.1.3/lib/python3.10/site-packages/click/core.py", line 1055, in main
    rv = self.invoke(ctx)
  File "/nix/store/f0sfxf4yjc0xsylxxn0syrpmkb5wlq01-python3.10-click-8.1.3/lib/python3.10/site-packages/click/core.py", line 1657, in invoke
    return _process_result(sub_ctx.command.invoke(sub_ctx))
  File "/nix/store/f0sfxf4yjc0xsylxxn0syrpmkb5wlq01-python3.10-click-8.1.3/lib/python3.10/site-packages/click/core.py", line 1404, in invoke
    return ctx.invoke(self.callback, **ctx.params)
  File "/nix/store/f0sfxf4yjc0xsylxxn0syrpmkb5wlq01-python3.10-click-8.1.3/lib/python3.10/site-packages/click/core.py", line 760, in invoke
    return __callback(*args, **kwargs)
  File "/nix/store/f0sfxf4yjc0xsylxxn0syrpmkb5wlq01-python3.10-click-8.1.3/lib/python3.10/site-packages/click/decorators.py", line 26, in new_func
    return f(get_current_context(), *args, **kwargs)
  File "/nix/store/qrdxj46nz3s5f7wgzl6n4y124iy47lvk-python3.10-molecule-5.1.0/lib/python3.10/site-packages/molecule/command/reset.py", line 48, in reset
    driver.reset()
  File "/nix/store/wy6k5cyyc1iqrgggpqx8ibkxrl3iv420-python3.10-molecule-plugins-23.4.1/lib/python3.10/site-packages/molecule_plugins/docker/driver.py", line 256, in reset
    import docker
ModuleNotFoundError: No module named 'docker'
```
I haven't digged but the issue might be a upstream issue (always calling docker even when I use podman or delegated driver)
