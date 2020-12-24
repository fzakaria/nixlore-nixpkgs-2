From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DNS broke for most programs after recent update on the nixos-unstable channel
Date: Thu, 24 Dec 2020 15:12:25 +0000
Message-ID: <107537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107537
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Most of my programs is unable resolve DNS after I updated my system to [this commit](https://github.com/NixOS/nixpkgs/commit/57a787c9fa91f149c86a1ce83d57e07cfa589e07) (from the last time nixos-ustables was updated which is approximately 14 days ago). This includes curl, chrome, resolvectl and nix which basically makes my system unusable. One really weird exception is the `drill` tool which is actually able to query both a remote server (such as 8.8.8.8) and the local systemd-resolved server to resolve DNS (which indicates that this is probably not the fault of systemd). There's also a error message in systemd-resolved's [log](https://pastebin.ubuntu.com/p/6YJHvN5GHS/) that said "Failed to escape hostname: Invalid argument". I also tried to edit my `/etc/resolv.conf` file to change the nameserver to 8.8.8.8 and that didn't change anything.

here are some examples of the errors returned by those programs:
```
$ resolvectl query google.com
resolve call failed: Operation not supported
```
**To Reproduce**
I don't really know how to reproduct this issue

**Expected behavior**
DNS should be working properley on all programs

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107537
