From: "halturin" <halturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome files "trash:///" Operation not supported
Date: Mon, 06 Dec 2021 13:35:30 +0000
Message-ID: <140860.c986783147@nixpkgs.nixlore.dev>
In-Reply-To: <140860@nixpkgs.nixlore.dev>
References: <140860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140860#issuecomment-986783147
X-GitHub-Login: halturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

am I missing something in my config?

```
❯❯❯❯ grep gvfs /etc/nixos/configuration.nix                                                                                                           
95:   services.gvfs.enable = true;
❯❯❯❯ ps ax | grep gvfs                                                                                                                                
   3258 ?        Ssl    0:00 /nix/store/sxgccp7dyg2rbiygjlby07rq7pvdr8i6-gvfs-1.48.1/libexec/gvfsd
   3271 ?        Sl     0:00 /nix/store/sxgccp7dyg2rbiygjlby07rq7pvdr8i6-gvfs-1.48.1/libexec/gvfsd-fuse /run/user/1000/gvfs -f
 108296 ?        Sl     0:00 /nix/store/sxgccp7dyg2rbiygjlby07rq7pvdr8i6-gvfs-1.48.1/libexec/gvfsd-trash --spawner :1.27 /org/gtk/gvfs/exec_spaw/0
 109036 ?        Ssl    0:00 /nix/store/sxgccp7dyg2rbiygjlby07rq7pvdr8i6-gvfs-1.48.1/libexec/gvfs-udisks2-volume-monitor
 109041 ?        Ssl    0:00 /nix/store/sxgccp7dyg2rbiygjlby07rq7pvdr8i6-gvfs-1.48.1/libexec/gvfs-gphoto2-volume-monitor
 109045 ?        Ssl    0:00 /nix/store/sxgccp7dyg2rbiygjlby07rq7pvdr8i6-gvfs-1.48.1/libexec/gvfs-afc-volume-monitor
 109050 ?        Ssl    0:00 /nix/store/sxgccp7dyg2rbiygjlby07rq7pvdr8i6-gvfs-1.48.1/libexec/gvfs-mtp-volume-monitor
 109054 ?        Ssl    0:00 /nix/store/sxgccp7dyg2rbiygjlby07rq7pvdr8i6-gvfs-1.48.1/libexec/gvfs-goa-volume-monitor
 109752 pts/5    S+     0:00 rg gvfs
❯❯❯❯     
```                                                                                                                                             
and I can confirm, that if I start nautilus right from the shell it works as expected.
