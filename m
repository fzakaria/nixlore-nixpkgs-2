From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Update request: tracker-miners 3.5.1
Date: Fri, 28 Apr 2023 03:31:56 +0000
Message-ID: <228639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228639
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: tracker-miners
- Latest released version: 3.5.1
- Current version on the unstable channel: 3.5.0

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

The package update itself is trivial, but I got stuck at addressing [tracker-miners!449](https://gitlab.gnome.org/GNOME/tracker-miners/-/merge_requests/449). There is now a `BTRFS_IOC_INO_LOOKUP` ioctl check [in `meson.build`](https://gitlab.gnome.org/GNOME/tracker-miners/-/blob/3.5.1/meson.build?ref_type=tags#L181) that runs:
```c
#include <errno.h>
#include <fcntl.h>
#include <sys/ioctl.h>
#include <linux/btrfs.h>

int main (int argc, char *argv[]) {
    struct btrfs_ioctl_ino_lookup_args args = { 0, };
    int fd = open ("/", O_RDONLY);
    int ret = ioctl (fd, BTRFS_IOC_INO_LOOKUP, &args);
    return (ret < 0 && errno != ENOTTY) ? 1 : 0;
}
```
The program seems to build fine, but does not exit with 0:
```
Checking if "BTRFS_IOC_INO_LOOKUP ioctl is available" runs: NO (1)
```
This makes the Btrfs subvolume feature disabled:
```
Feature Support:
    BTRFS subvolumes:                       false
```
I am not sure where to get start to enable this since in [tracker-miners#267](https://gitlab.gnome.org/GNOME/tracker-miners/-/issues/267) they decide this will be a hard check on next major bump (well, it should be possible to opt-out but it should be possible [to have it enabled](https://build.opensuse.org/public/build/openSUSE:Factory/standard/x86_64/tracker-miners/_log) I guess).

@jtojnar :see_no_evil:

-----

Note for maintainers: Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228639
