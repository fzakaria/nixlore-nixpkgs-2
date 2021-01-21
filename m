From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ZFS legacy mounting not working after recent version update (zfs: 2.0.0 -> 2.0.1)
Date: Thu, 21 Jan 2021 18:25:41 +0000
Message-ID: <110376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110376
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When booting with ZFS legacy mountpoints like this:
```nix
{
  fileSystems."/tank/media" = {
    device = "tank/media";
    fsType = "zfs";
  };
  boot.supportedFilesystems = [ "zfs" ];
  boot.zfs.enableUnstable = true; # this doesn't seem to matter
}
```
the boot fails as described in this post:
https://discourse.nixos.org/t/since-updating-zfs-recently-one-of-my-volumes-fails-to-mount-at-boot/11054

**To Reproduce**
I guess this is difficult if not anyone is having this issue with legacy mountpoints, but it seems that in the linked discourse post, I'm not the only one with this issue.

But I've tested it just on this commit: https://github.com/NixOS/nixpkgs/commit/e44a4abdbeb479a6cff041a80be9ec9e2cfa78ce
where it fails, and on this (just one commit before): https://github.com/NixOS/nixpkgs/commit/c92a996c8f82467bcdd8566981d0c71b42c74833
And there everything works.

**Expected behavior**

Mounting of legacy ZFS mountpoints succeeds while booting.

**Notify maintainers**
@hmenke @jcumming @jonringer  @wizeman @fpletz @globin @Mic92

<!--
**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```
-->

---
GitHub: https://github.com/NixOS/nixpkgs/issues/110376
