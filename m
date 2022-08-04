From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?`msmtp/paths.patch`_doesn=E2=80=99t_fully_apply?=
Date: Thu, 04 Aug 2022 23:45:26 +0000
Message-ID: <185164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185164
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Some of the changes from `pkgs/applications/networking/msmtp/paths.patch` don’t make it into the final msmtp package.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Take a look at `pkgs/applications/networking/msmtp/paths.patch`. It should contain something that looks like this:
    ```patch
    diff --git a/scripts/msmtpq/msmtpq b/scripts/msmtpq/msmtpq
    index bdb4fb8..1363a67 100755
    --- a/scripts/msmtpq/msmtpq
    +++ b/scripts/msmtpq/msmtpq
    […]
    @@ -207,10 +219,7 @@ connect_test() {
        ping -qnc1 -w4 8.8.8.8 >/dev/null 2>&1 || return 1
    
    elif [ "$EMAIL_CONN_TEST" = 'n' ] ; then                     # use netcat (nc) test
    -    # must, of course, have netcat (nc) installed
    -    which nc >/dev/null 2>&1 || \
    -      log -e 1 "msmtpq : can't find netcat executable [ nc ]"  # if not found - complain ; quit
    -    'nc' -vz www.debian.org 80 >/dev/null 2>&1 || return 1
    +    @nc@ -vz www.debian.org 80 >/dev/null 2>&1 || return 1
    
    elif [ "$EMAIL_CONN_TEST" = 's' ] ; then                     # use sh sockets test
        # note that this does not work on debian systems
    ```
2. From the root of this repo, run `nix-build -A msmtp`
3. Inspect the contents of `result/bin/msmtpq`

### Expected behavior
These lines shouldn’t be present in the result:
```bash
    # must, of course, have netcat (nc) installed
    which nc >/dev/null 2>&1 || \
      log -e 1 "msmtpq : can't find netcat executable [ nc ]"  # if not found - complain ; quit
    'nc' -vz www.debian.org 80 >/dev/null 2>&1 || return 1
```
Instead, they should have been replaced with:
```bash
    <path-to-nc> -vz www.debian.org 80 >/dev/null 2>&1 || return 1
```
### Additional context
I was trying to create a systemd service that uses msmtpq, but I kept getting the error “msmtpq : can't find netcat executable [ nc ]”. [In the end, here’s what I had to do](https://jasonyundt.website/gitweb?p=jasons-nixos-config;a=commitdiff;h=01e0bbb7c35e887bddcb5c6742a8a89c95ee9572):
```nix
systemd.services.flush-msmtpq-queue = let
  dependencies = [ "network-online.target" ];
in {
  wants = dependencies;
  after = dependencies;
  description = "try to send any emails that are stuck in msmtpq’s queue";

  path = with pkgs; [
    msmtp
    # netcat-gnu is a dependency of msmtp [1], but, for
    # whatever reason, msmtpq is failing to find the netcat
    # executable when I run it from a systemd service.
    #
    # [1]: <https://github.com/NixOS/nixpkgs/blob/36b9f3d40b822eadfc5c81c9762404d2d3d8374b/pkgs/applications/networking/msmtp/default.nix#L2>
    netcat-gnu
    # msmtpq uses which to test whether or not the nc
    # command is available. Unfortunately, msmtpq makes an
    # incorrect assumption. It tells you that nc isn’t
    # available if running “which nc” fails [1]. “which nc”
    # will fail if nc isn’t available, but “which nc” will
    # also fail if which isn’t available.
    #
    # [1]: <https://git.marlam.de/gitweb/?p=msmtp.git;a=blob;f=scripts/msmtpq/msmtpq;h=4b074dea78e2052a6b7e34a27b2dab5d24e3fbb4;hb=0f8e1c49f7b915c0a70d204e2fd5ffb7979f11b6#l211>
    which
  ];
  script = ''
    msmtpq --q-mgmt -r
  '';
};
```
It took me a long time to realize that I needed to install `which`, especially since the patch made it look like the part that uses `which` was removed.

### Notify maintainers

@peterhoeg

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.58, NixOS, 22.05 (Quokka), 22.05.2167.a9f66ae6401`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

$ 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185164
