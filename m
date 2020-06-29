From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/networkd: cannot use the option DNSDefaultRoute=
Date: Mon, 29 Jun 2020 12:53:35 +0000
Message-ID: <91761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91761
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I cannot use the option `DNSDefaultRoute=` in [`systemd.network.networks.<name>.networkConfig`](https://nixos.org/nixos/manual/options.html#opt-systemd.network.networks._name_.networkConfig).

**To Reproduce**
Steps to reproduce the behavior:
1. Set `systemd.network.networks.<name>.networkConfig = { DNSDefaultRoute = true; };`
2. Notice the error message `Systemd Network has extra fields [DNSDefaultRoute].`

**Expected behavior**
We should be able to use the option `DNSDefaultRoute=`.

**Additional context**
The problem seems to originate from the following *stale* assertion: https://github.com/NixOS/nixpkgs/blob/e0f4ee72bc08beb30b840d662b2ded5a9b0888a3/nixos/modules/system/boot/networkd.nix#L199

**Notify maintainers**
@arianvp @flokli @andir

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.49, NixOS, 20.03post-git (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module:
- nixos/networkd
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91761
