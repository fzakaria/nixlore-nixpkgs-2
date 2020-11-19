From: "roybatty2019" <roybatty2019@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: x2goserver does not function: missing dependency?
Date: Thu, 19 Nov 2020 11:39:52 +0000
Message-ID: <104266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104266
X-GitHub-Login: roybatty2019
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just install nixos for the first time.

I added x2goserver to environment.systemPackages in /etc/nixos/desktop.nix and ran "nixos-rebuild switch"

This completed apparently successfully, however attempting to connect to the x2goserver failed with an error: "Connection failed. bash: x2golistdesktops: command not found"

As a test I ran x2golistdesktops locally on the nixos system. It fails like this:
[robb@novena:~]$ x2golistdesktops
unknown backend  at /nix/store/65x7c4dnd8yzn5i37knhiwqxfa95jyv8-perl-5.32.0-env/lib/perl5/site_perl/5.32.0/X2Go/Server/DB.pm line 63.
Compilation failed in require at /nix/store/lhp2ip489v8qm8mcpf31hm6rgkjdbkdz-x2goserver-4.1.0.3/bin/.x2golistsessions-wrapped line 26.
BEGIN failed--compilation aborted at /nix/store/lhp2ip489v8qm8mcpf31hm6rgkjdbkdz-x2goserver-4.1.0.3/bin/.x2golistsessions-wrapped line 26.

It seems that some Perl database backend access module is expected but not found.
This may also be the cause of the failure to connect.

**Notify maintainers**

Not sure what the above means, I should send email or what? Doesn't the defect tracking system contact them automatically? According to a nixos package search the maintainer is:
averelld <averell+nixos@rxd4.com>

This is on an ARM architecture system (novena laptop), as you can see below.

nix-shell -p nix-info --run "nix-info -m"
 - system: `"armv7l-linux"`
 - host os: `Linux 5.7.0-rc2, NixOS, 21.03pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

FYI "nix-channel --list" returns:
nixos https://nixos.org/channels/nixos-unstable

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104266
