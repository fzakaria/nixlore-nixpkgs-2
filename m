From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `programs.bash.shellInit` affects `sh` shell too
Date: Wed, 01 Jun 2022 07:27:47 +0000
Message-ID: <175704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175704
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The documentation of `programs.bash.shellInit` limits the effect of the option to bash shell only, while `/etc/profile` is commonly read by `sh` too. This can lead to unexpected breakage, e. g. `sh` does not allow hyphens (`-`) in function names, while `bash` does.

I experienced this problem with [greetd](https://git.sr.ht/~kennylevinsen/greetd).

### Steps To Reproduce
Steps to reproduce the behavior:

1. Add a function with a hyphen in the name to `programs.bash.shellInit` in your configuration:
```nix
programs.bash.shellInit = ''
  function break-greetd() {
    echo "Now it's broken"
  }
''
```
2. Enable `greetd` service (cf. <https://nixos.wiki/wiki/Greetd>):
```nix
services.greetd = {
  enable = true;
  settings = {
    default_session = {
      command = "${pkgs.greetd.tuigreet}/bin/tuigreet --time"; # doesn't matter
      user = "greeter";
    };
  };
};
```
3. Observe `greetd` crashing for no obvious reason:
```
Mai 31 18:23:31 florian-p15 greetd[2034]: error: check_children: greeter exited without creating a session
Mai 31 18:23:30 florian-p15 systemd[1]: Started greetd.service.
Mai 31 18:23:31 florian-p15 systemd[1]: greetd.service: Deactivated successfully.
Mai 31 18:23:31 florian-p15 systemd[1]: greetd.service: Scheduled restart job, restart counter is at 1.
Mai 31 18:23:31 florian-p15 systemd[1]: Stopped greetd.service.
Mai 31 18:23:31 florian-p15 systemd[1]: Started greetd.service.
Mai 31 18:25:06 florian-p15 greetd[2150]: pam_unix(greetd:session): session opened for user greeter(uid=992) by (uid=0)
Mai 31 18:25:06 florian-p15 greetd[2150]: pam_unix(greetd:session): session closed for user greeter
Mai 31 18:25:06 florian-p15 greetd[2149]: error: check_children: greeter exited without creating a session
Mai 31 18:25:06 florian-p15 systemd[1]: greetd.service: Deactivated successfully.
Mai 31 18:25:07 florian-p15 systemd[1]: greetd.service: Scheduled restart job, restart counter is at 1.
Mai 31 18:25:07 florian-p15 systemd[1]: Stopped greetd.service.
Mai 31 18:25:07 florian-p15 systemd[1]: Started greetd.service.
Mai 31 18:25:07 florian-p15 greetd[3733]: pam_unix(greetd:session): session opened for user greeter(uid=992) by (uid=0)
Mai 31 18:25:07 florian-p15 greetd[3733]: pam_unix(greetd:session): session closed for user greeter
Mai 31 18:25:07 florian-p15 greetd[3732]: error: check_children: greeter exited without creating a session
Mai 31 18:25:07 florian-p15 systemd[1]: greetd.service: Deactivated successfully.
Mai 31 18:25:07 florian-p15 systemd[1]: greetd.service: Scheduled restart job, restart counter is at 2.
Mai 31 18:25:07 florian-p15 systemd[1]: Stopped greetd.service.
Mai 31 18:25:07 florian-p15 systemd[1]: Started greetd.service.
Mai 31 18:25:07 florian-p15 greetd[3736]: pam_unix(greetd:session): session opened for user greeter(uid=992) by (uid=0)
Mai 31 18:25:07 florian-p15 greetd[3736]: pam_unix(greetd:session): session closed for user greeter
Mai 31 18:25:07 florian-p15 greetd[3735]: error: check_children: greeter exited without creating a session
Mai 31 18:25:07 florian-p15 systemd[1]: greetd.service: Deactivated successfully.
Mai 31 18:25:07 florian-p15 systemd[1]: greetd.service: Scheduled restart job, restart counter is at 3.
```
4. Remove the function from `programs.bash.shellInit` and see `greetd` running now.

### Expected behavior

An option called `bash.shellInit` whose documentation only mentions bash should not allow breaking the initialization of another shell. Or it should document to only use `sh` compatible code.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

Since `greetd` is the first program I experienced this problem with, the problem may also lie withing the way `greetd` initializes its shells for executing commands (i. e. explicitly sourcing /etc/profile; cf. <https://git.sr.ht/~kennylevinsen/greetd/tree/master/item/greetd/src/session/worker.rs#L214> and <https://git.sr.ht/~kennylevinsen/greetd/tree/master/item/greetd/src/session/worker.rs#L245>).

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/r117jrgb4nlfspk212gla8z5zgx45s22-nix-info
copying path '/nix/store/r117jrgb4nlfspk212gla8z5zgx45s22-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.40-xanmod1, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/175704
