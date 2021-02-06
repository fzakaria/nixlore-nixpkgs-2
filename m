From: "madonius" <madonius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim_configurable does not set the `backspace` option
Date: Sat, 06 Feb 2021 14:07:27 +0000
Message-ID: <112150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112150
X-GitHub-Login: madonius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I install vim with vim_configurable the `backspace` option is not being set. This leads to rather wonky behaviour.

**To Reproduce**
Steps to reproduce the behavior:
1. Add
    ```
      {
        environment.variables = { EDITOR = "vim"; };
      
        environment.systemPackages = with pkgs; [
          ((vim_configurable.override { python = python3; }).customize{
            name = "vim";
            vimrcConfig.packages.myplugins = with pkgs.vimPlugins; {
              start = [
              ];
              opt = [];
            };
            vimrcConfig.customRC = ''
            '';
          }
        )];
      }
   ```
2. Start editing a file
3. Try to delete a newline with backspace

**Expected behavior**
Default behaviour same as with the vim package

**Notify maintainers**
@jonringer

**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/ajidkqg53y0zvh0m5cjgqiw3pf9cvlf0-bash-interactive-4.4-p23-dev
copying path '/nix/store/ajidkqg53y0zvh0m5cjgqiw3pf9cvlf0-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.94, NixOS, 20.09.2947.2b9daa020d4 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112150
