From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-fhs-userenv-bubblewrap: handle roaming CIFS filesystems mounted in a root subdir
Date: Sun, 28 May 2023 02:20:40 +0000
Message-ID: <189160.c1565806215@nixpkgs.nixlore.dev>
In-Reply-To: <189160@nixpkgs.nixlore.dev>
References: <189160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189160#issuecomment-1565806215
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found that a way to unblock is stop the systemd mount that's causing the problem.

```
❯ systemctl | rg -i nas
  mnt-nas.automount                                                                                                                           loaded active     running         mnt-nas.automount
  mnt-nas.mount                                                                                                                               loaded activating mounting  start /mnt/nas

❯ sudo systemctl status mnt-nas.automount
● mnt-nas.automount
     Loaded: loaded (/etc/fstab; generated)
     Active: active (running) since Fri 2023-05-26 10:05:29 PDT; 1 day 9h ago
   Triggers: ● mnt-nas.mount
      Where: /mnt/nas
       Docs: man:fstab(5)
             man:systemd-fstab-generator(8)

May 27 19:16:21 austin-work systemd[1]: mnt-nas.automount: Got automount request for /mnt/nas, triggered by 539849 (.gvfsd-recent-w)
May 27 19:16:31 austin-work systemd[1]: mnt-nas.automount: Got automount request for /mnt/nas, triggered by 539849 (.gvfsd-recent-w)
May 27 19:16:41 austin-work systemd[1]: mnt-nas.automount: Got automount request for /mnt/nas, triggered by 479117 (.gvfsd-recent-w)
May 27 19:16:51 austin-work systemd[1]: mnt-nas.automount: Got automount request for /mnt/nas, triggered by 608084 (.gvfsd-recent-w)
May 27 19:17:01 austin-work systemd[1]: mnt-nas.automount: Got automount request for /mnt/nas, triggered by 539849 (.gvfsd-recent-w)
May 27 19:17:12 austin-work systemd[1]: mnt-nas.automount: Got automount request for /mnt/nas, triggered by 479117 (.gvfsd-recent-w)
May 27 19:17:22 austin-work systemd[1]: mnt-nas.automount: Got automount request for /mnt/nas, triggered by 539849 (.gvfsd-recent-w)
May 27 19:17:32 austin-work systemd[1]: mnt-nas.automount: Got automount request for /mnt/nas, triggered by 608084 (.gvfsd-recent-w)
May 27 19:17:42 austin-work systemd[1]: mnt-nas.automount: Got automount request for /mnt/nas, triggered by 608084 (.gvfsd-recent-w)
May 27 19:17:53 austin-work systemd[1]: mnt-nas.automount: Got automount request for /mnt/nas, triggered by 479117 (.gvfsd-recent-w)

❯ sudo systemctl stop mnt-nas.automount
```
