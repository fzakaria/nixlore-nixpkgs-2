From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkexec` always fails (exit code 127)
Date: Mon, 07 Jun 2021 15:50:34 +0000
Message-ID: <126026.c856056279@nixpkgs.nixlore.dev>
In-Reply-To: <126026@nixpkgs.nixlore.dev>
References: <126026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126026#issuecomment-856056279
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
~ > echo $SHELL
/run/current-system/sw/bin/zsh
~ > cat /etc/shells
/run/current-system/sw/bin/bash
/run/current-system/sw/bin/sh
/nix/store/fgbzvd4c6nly9m4dpczrxybdpkm8mnk3-bash-interactive-4.4-p23/bin/bash
/nix/store/fgbzvd4c6nly9m4dpczrxybdpkm8mnk3-bash-interactive-4.4-p23/bin/sh
/bin/sh
```
I would expect `zsh` to be in there as well, as I have it enabled in both my `configuration.nix` and `home-manager` config.
```nix
# In configuration.nix
users.users.<name>.shell = pkgs.zsh;

# In home-manager config
programs.zsh.enable = true;
```
I encountered this issue when packaging [GWE](https://gitlab.com/leinardi/gwe). It seem to fail when applying the configuration as it [attempts to launch `pkexec`](https://gitlab.com/leinardi/gwe/-/blob/9888d4cd0103743034ef8e22ea091097d7b02d0f/gwe/repository/nvidia_repository.py#L231), which returns exit code 127. Currently, i can work around this by running it with root but that seems like a bit of a dirty solution.

I have tried setting the `SHELL` environment variable to `stdenv.shell`, and `runtimeShell` with no success.
