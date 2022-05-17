From: "groves" <groves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: set-environment doesn't affect environment in ssh -c with fish shell
Date: Tue, 17 May 2022 17:18:46 +0000
Message-ID: <173421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173421
X-GitHub-Login: groves
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When I run a command on a NixOS host via `ssh -c` with fish as my user's shell, the values in [setEnvironment](https://github.com/oxij/nixpkgs/blob/7226ab90843f8cb366f0e6f90ba16e8214e19bdb/nixos/modules/programs/fish.nix#L116) aren't set.

I noticed this when SSHing in using Kitty's SSH integration. Kitty appends to XDG_DATA_DIRS to add functions to Fish to integrate back to the terminal over SSH: https://sw.kovidgoyal.net/kitty/shell-integration/#how-it-works. Because setEnvironment isn't setting `__NIXOS_SET_ENVIRONMENT_DONE` when `fish -c` is run by ssh, the setEnvironment script is sourced when Kitty starts fish as my interactive shell. That clobbers the value Kitty added to XDG_DATA_DIRS and [breaks the shell integration](https://github.com/kovidgoyal/kitty/issues/5085). 
### Steps To Reproduce

To see it fail, run `ssh a_nixos_host_with_fish -c env | grep __`. That produces this for me:

```
groves@baladi ~/nix> ssh jojr env | grep __
__fish_nixos_env_preinit_sourced=1
```

If I then ssh into the host and run env, I get this:

```
groves@baladi ~/nix> ssh jojr
Last login: Tue May 17 12:48:52 2022 from 10.0.2.2
Welcome to fish, the friendly interactive shell
Type help for instructions on how to use fish
cgroves@jojr ~> env | grep __
__fish_nixos_env_preinit_sourced=1
__NIXOS_SET_ENVIRONMENT_DONE=1
```


### Expected behavior
`__NIXOS_SET_ENVIRONMENT_DONE` to be set in the first command, too.

### Additional context
I believe this is happening due to this interaction between fish foreign env, Nix's bash, and ssh:
1. When fish starts up on NixOS, it [uses foreign env to source setEnvironment](https://github.com/oxij/nixpkgs/blob/7226ab90843f8cb366f0e6f90ba16e8214e19bdb/nixos/modules/programs/fish.nix#L116)
2. That calls [bash -c 'env'](https://github.com/oh-my-fish/plugin-foreign-env/blob/b3dd471bcc885b597c3922e4de836e06415e52dd/functions/fenv.main.fish#L27) to get the environment before sourcing
3. Nix's bash has [SSH_SOURCE_BASHRC](https://github.com/NixOS/nixpkgs/blob/6e6ba864b32a474e51e9e0ecfa81bfc0caa03db1/pkgs/shells/bash/5.1.nix#L48) enabled
4. With SSH_SOURCE_BASHRC on, bash [executes /etc/bashrc even if it's passed -c](https://github.com/bminor/bash/blob/9439ce094c9aa7557a9d53ac7b412a23aa66e36b/shell.c#L1119)

All of that means that when that first `bash -c` runs in foreign env, it gets an environment with `__NIXOS_SET_ENVIRONMENT_DONE` set by the execution of bash. That means it [finds no difference between the initial environment and the one where setEnvironment has been sourced](https://github.com/oh-my-fish/plugin-foreign-env/blob/b3dd471bcc885b597c3922e4de836e06415e52dd/functions/fenv.main.fish#L48). All that together means it doesn't set any variables in fish.

This doesn't happen when you login via SSH as that's an interactive shell and the SSH_SOURCE_BASHRC code doesn't run. It also doesn't cause as much harm as it might in non-interactive fish as [pam sets the values in sessionVariables in the environment before the shell runs](https://github.com/NixOS/nixpkgs/blob/6e6ba864b32a474e51e9e0ecfa81bfc0caa03db1/nixos/modules/config/system-environment.nix#L68). That has some of the items in PATH, XDG_DATA_DIRS and so on in it, but there's more that come from setEnvironment.

It looks like SSH_SOURCE_BASHRC was [added ages and ages ago](https://github.com/NixOS/nixpkgs/commit/c441868a7e536240c65f5214b3923183403f8bf9). I've built against a Nixpkgs with it disabled and confirmed it fixes the issue for fish. Unfortunately that also means that if I have bash set as my shell, `ssh -c` stops sourcing setEnvironment. It's still functional since pam is setting up a partial environment, but I'm guessing flipping that flag off would break someone.

It does appear that turning on `fish.useBabelfish` in my NixOS config fixes this. Makes sense since that doesn't use bash to do the sourcing. That's the best fix I've found for this. May be worth making it the default to keep others from hitting the issue?

### Notify maintainers
@cole-h 

### Metadata
```console
cgroves@jojr ~/d/nixpkgs (nixos-unstable)> nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.06 MiB download, 0.30 MiB unpacked):
  /nix/store/qirs6jcjjf87nv84lp2iz7kkq5g7jrsa-bash-interactive-5.1-p16-dev
copying path '/nix/store/qirs6jcjjf87nv84lp2iz7kkq5g7jrsa-bash-interactive-5.1-p16-dev' from 'https://cache.nixos.org'...
 - system: `"aarch64-linux"`
 - host os: `Linux 5.15.37, NixOS, 22.05 (Quokka), 22.05pre378420.0623ef8417a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173421
