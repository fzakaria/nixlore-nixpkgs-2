From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitstatus zsh integration is broken
Date: Mon, 24 Aug 2020 02:40:56 +0000
Message-ID: <96135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96135
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The zsh integration provided by `gitstatus.plugin.zsh` is broken.

**To reproduce**

1. Install gitstatus and zsh with `nix-env -iA nixpkgs.gitAndTools.gitstatus -A nixpkgs.zsh`.
2. Create a new empty directory and `cd` into it. Create a file called `.zshrc` with the following contents:

       GITSTATUS_LOG_LEVEL=DEBUG
       . ~/.nix-profile/gitstatus.plugin.zsh
       
       gitstatus_stop PROMPT && gitstatus_start PROMPT
       gitstatus_query PROMPT
       if [[ $? -ne 0 ]]; then
           print -- 'Something went wrong with gitstatus'
       elif [[ $VCS_STATUS_RESULT != "ok-sync" ]]; then
           print -- 'Not in a Git repo'
       else
           print -- 'Currently within a Git repo'
       fi

3. Initialize a new Git repository within this directory with `git init`.
4. Run `ZDOTDIR=. zsh` to start a new zsh session that uses this .zshrc as the startup file.

**Expected behavior**

You should see the message “Currently within a Git repo.”

**Actual behavior**

You see the message “gitstatus failed to initialize,” followed by many lines of log messages. The “something went wrong” message is printed.

**Cause**

The problem is indicated by these lines near the end of the daemon log:

    +_gitstatus_daemon:47> set -- -n -d /nix/store/amqmbs3wcligq62lc56997ah5x7qpdkc-gitstatus-1.2.2 -s darwin -m x86_64 -p 'printf . >&14' -- _gitstatus_set_daemon
    +_gitstatus_daemon:48> source /nix/store/amqmbs3wcligq62lc56997ah5x7qpdkc-gitstatus-1.2.2/install
    _gitstatus_daemon:source:48: no such file or directory: /nix/store/amqmbs3wcligq62lc56997ah5x7qpdkc-gitstatus-1.2.2/install
    +_gitstatus_daemon:48> return
    +_gitstatus_daemon:84> local -i ret=127

The gitstatus.prompt.zsh script is trying to run the `install` script that ships with gitstatus, but this script is not installed by the Nix derivation.

**Workaround**

You can override the derivation by adding this to your `config.nix`:

    gitstatus = pkgs.gitAndTools.gitstatus.overrideAttrs (oldAttrs: {
      patchPhase = ''
        sed -i "4i GITSTATUS_DAEMON=$out/bin/gitstatusd" install
      '';
      installPhase = oldAttrs.installPhase + ''
        install -Dm555 install $out
        install -Dm444 build.info $out
      '';
    });

This isn’t a full solution, though, because it creates the symlinks `~/.nix-profile/install` and `~/.nix-profile/build.info` even though the end user almost certainly doesn’t want these.

**Notify maintainers**

@mmlb @mweinelt

**Metadata**

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.7`
 - channels(bdesham): `"nixpkgs-20.09pre239139.a19e16756b6"`
 - nixpkgs: `/Users/bdesham/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [gitAndTools.gitstatus]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96135
