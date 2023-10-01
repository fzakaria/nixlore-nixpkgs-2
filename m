From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim updater: keep a valid generated.nix at all times
Date: Sun, 01 Oct 2023 10:24:25 +0000
Message-ID: <258367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258367
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

If you interrupt the vimPlugins updater  at the correct time, it is possible to write a generated.nix with invalid syntax.

### Steps To Reproduce
Steps to reproduce the behavior:
1.  pkgs/applications/editors/vim/plugins/update.py
2. hit Ctrl-C at some point
3. try to eval vimPlugins, it will fail if generated.nix is borked
```
^CTraceback (most recent call last):
  File "/nix/store/bx4kyr7a3b58sz0y9f6pxbs4bc65hqxs-vim-plugins-updater-0.1/bin/..update.py-wrapped-wrapped", line 162, in <module>
    main()
  File "/nix/store/bx4kyr7a3b58sz0y9f6pxbs4bc65hqxs-vim-plugins-updater-0.1/bin/..update.py-wrapped-wrapped", line 158, in main
    editor.run()
  File "/nix/store/bx4kyr7a3b58sz0y9f6pxbs4bc65hqxs-vim-plugins-updater-0.1/bin/pluginupdate.py", line 560, in run
    getattr(self, command)(args)
  File "/nix/store/bx4kyr7a3b58sz0y9f6pxbs4bc65hqxs-vim-plugins-updater-0.1/bin/..update.py-wrapped-wrapped", line 129, in update
    pluginupdate.update_plugins(self, args)
  File "/nix/store/bx4kyr7a3b58sz0y9f6pxbs4bc65hqxs-vim-plugins-updater-0.1/bin/pluginupdate.py", line 795, in update_plugins
    update()
  File "/nix/store/bx4kyr7a3b58sz0y9f6pxbs4bc65hqxs-vim-plugins-updater-0.1/bin/pluginupdate.py", line 437, in update
    self.generate_nix(plugins, outfile)
  File "/nix/store/bx4kyr7a3b58sz0y9f6pxbs4bc65hqxs-vim-plugins-updater-0.1/bin/..update.py-wrapped-wrapped", line 80, in generate_nix
    content = self.plugin2nix(pdesc, plugin)
  File "/nix/store/bx4kyr7a3b58sz0y9f6pxbs4bc65hqxs-vim-plugins-updater-0.1/bin/..update.py-wrapped-wrapped", line 93, in plugin2nix
    luaPlugins = run_nix_expr(GET_PLUGINS_LUA, self.nixpkgs)
  File "/nix/store/bx4kyr7a3b58sz0y9f6pxbs4bc65hqxs-vim-plugins-updater-0.1/bin/pluginupdate.py", line 345, in run_nix_expr
    out = subprocess.check_output(cmd)
  File "/nix/store/pzf6dnxg8gf04xazzjdwarm7s03cbrgz-python3-3.10.12/lib/python3.10/subprocess.py", line 421, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
  File "/nix/store/pzf6dnxg8gf04xazzjdwarm7s03cbrgz-python3-3.10.12/lib/python3.10/subprocess.py", line 505, in run
    stdout, stderr = process.communicate(input, timeout=timeout)
  File "/nix/store/pzf6dnxg8gf04xazzjdwarm7s03cbrgz-python3-3.10.12/lib/python3.10/subprocess.py", line 1141, in communicate
    stdout = self.stdout.read()
KeyboardInterrupt
```
### Expected behavior
Always have a valid generated.nix, for that write the new generated.nix only at the end and swap old and new at the end, like for the luarocks updater.

### Additional context

### Notify maintainers

---
GitHub: https://github.com/NixOS/nixpkgs/issues/258367
