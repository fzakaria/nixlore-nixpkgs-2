From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/pam: added `origin` option to pamu2f
Date: Thu, 21 Jul 2022 09:46:35 +0000
Message-ID: <167514.c1191276899@nixpkgs.nixlore.dev>
In-Reply-To: <167514@nixpkgs.nixlore.dev>
References: <167514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167514#issuecomment-1191276899
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change seems to break pam with the following config:
```
  security.pam = {
    services.sudo.u2fAuth = true;
    u2f.cue = true;
  };

```

```
Jul 21 11:39:31 host su[7329]: PAM (su) illegal module type: cue
Jul 21 11:39:31 host su[7329]: PAM (su) no control flag supplied
Jul 21 11:39:31 host su[7329]: PAM (su) no module name supplied
```

```
root@host /e/pam.d# grep cue *
chfn: cue  
chpasswd: cue  
chsh: cue  
cups: cue  
groupadd: cue  
groupdel: cue  
groupmems: cue  
groupmod: cue  
i3lock: cue  
i3lock-color: cue  
login: cue  
passwd: cue  
polkit-1: cue  
runuser: cue  
runuser-l: cue  
sshd: cue  
su: cue  
sudo:auth sufficient /nix/store/fdvbhzdvl4i8hr4vvk0nry701sj869nw-pam_u2f-1.2.0/lib/security/pam_u2f.so    cue  
systemd-user: cue  
useradd: cue  
userdel: cue  
usermod: cue  
vlock: cue  
xlock: cue  
xscreensaver: cue  


```
