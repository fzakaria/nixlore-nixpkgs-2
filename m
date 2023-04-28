From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: tracker-miners 3.5.1
Date: Fri, 28 Apr 2023 13:19:01 +0000
Message-ID: <228639.c1527553087@nixpkgs.nixlore.dev>
In-Reply-To: <228639@nixpkgs.nixlore.dev>
References: <228639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228639#issuecomment-1527553087
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently, it falls back to success since I do not use BTRFS: `-1 25 Inappropriate ioctl for device` (both inside and outside the sandbox)

Modified `test.c`
```c
#include <errno.h>
#include <fcntl.h>
#include <stdio.h>
#include <string.h>
#include <sys/ioctl.h>
#include <linux/btrfs.h>

int main (int argc, char *argv[]) {
    struct btrfs_ioctl_ino_lookup_args args = { 0, };
    int fd = open ("/", O_RDONLY);
    int ret = ioctl (fd, BTRFS_IOC_INO_LOOKUP, &args);
    printf("%d %d %s\n", ret, errno, strerror(errno));
    return (ret < 0 && errno != ENOTTY) ? 1 : 0;
}
```
So that does not really sound like a good test.

**Edit:** I [asked upstream](https://gitlab.gnome.org/GNOME/tracker-miners/-/issues/267#note_1733573).
