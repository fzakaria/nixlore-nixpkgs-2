From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: can't see symlinked files created by FHS environment
Date: Tue, 14 Nov 2023 19:02:27 +0000
Message-ID: <224410.c1810979566@nixpkgs.nixlore.dev>
In-Reply-To: <224410@nixpkgs.nixlore.dev>
References: <224410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224410#issuecomment-1810979566
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The result of the derivation for `alsa-plugins` contains symbolic links to itself:

Click to see the tree
```
result
├── etc
│   └── alsa
│       └── conf.d
│           ├── 10-speexrate.conf -> ../../../share/alsa/alsa.conf.d/10-speexrate.conf
│           ├── 50-arcam-av-ctl.conf -> ../../../share/alsa/alsa.conf.d/50-arcam-av-ctl.conf
│           ├── 50-jack.conf -> ../../../share/alsa/alsa.conf.d/50-jack.conf
│           ├── 50-oss.conf -> ../../../share/alsa/alsa.conf.d/50-oss.conf
│           ├── 50-pulseaudio.conf -> ../../../share/alsa/alsa.conf.d/50-pulseaudio.conf
│           ├── 60-upmix.conf -> ../../../share/alsa/alsa.conf.d/60-upmix.conf
│           ├── 60-vdownmix.conf -> ../../../share/alsa/alsa.conf.d/60-vdownmix.conf
│           ├── 98-usb-stream.conf -> ../../../share/alsa/alsa.conf.d/98-usb-stream.conf
│           └── 99-pulseaudio-default.conf.example
├── lib
│   └── alsa-lib
│       ├── libasound_module_conf_pulse.la
│       ├── libasound_module_conf_pulse.so
│       ├── libasound_module_ctl_arcam_av.la
│       ├── libasound_module_ctl_arcam_av.so
│       ├── libasound_module_ctl_oss.la
│       ├── libasound_module_ctl_oss.so
│       ├── libasound_module_ctl_pulse.la
│       ├── libasound_module_ctl_pulse.so
│       ├── libasound_module_pcm_jack.la
│       ├── libasound_module_pcm_jack.so
│       ├── libasound_module_pcm_oss.la
│       ├── libasound_module_pcm_oss.so
│       ├── libasound_module_pcm_pulse.la
│       ├── libasound_module_pcm_pulse.so
│       ├── libasound_module_pcm_upmix.la
│       ├── libasound_module_pcm_upmix.so
│       ├── libasound_module_pcm_usb_stream.la
│       ├── libasound_module_pcm_usb_stream.so
│       ├── libasound_module_pcm_vdownmix.la
│       ├── libasound_module_pcm_vdownmix.so
│       ├── libasound_module_rate_speexrate_best.so -> libasound_module_rate_speexrate.so
│       ├── libasound_module_rate_speexrate.la
│       ├── libasound_module_rate_speexrate_medium.so -> libasound_module_rate_speexrate.so
│       └── libasound_module_rate_speexrate.so
└── share
    └── alsa
        └── alsa.conf.d
            ├── 10-speexrate.conf
            ├── 50-arcam-av-ctl.conf
            ├── 50-jack.conf
            ├── 50-oss.conf
            ├── 50-pulseaudio.conf
            ├── 60-upmix.conf
            ├── 60-vdownmix.conf
            └── 98-usb-stream.conf
```
Bottle's wrapper binds `/etc/alsa` via `--ro-bind`, which, I think, prevents Wine from navigating the symbolic links. I created https://github.com/NixOS/nixpkgs/pull/267504 to make the wrapper bind `/etc/alsa` via `--symbolic`, instead.

Here's the wrapper command before
```
/nix/store/yv597q0sklzanqxckc4q1jgcs0nqsknb-bubblewrap-0.8.0/bin/bwrap \
  --dev-bind /dev /dev \
  --proc /proc \
  --chdir /home/paveloom/Repositories/paveloom/nixpkgs-env/nixpkgs \
  --die-with-parent \
  --ro-bind /nix /nix \
  --tmpfs /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/etc \
  --symlink /etc/ld.so.conf /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/etc/ld.so.conf \
  --symlink /etc/ld.so.cache /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/etc/ld.so.cache \
  --ro-bind /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/etc/rpc /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/etc/rpc \
  --remount-ro /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/etc \
  --tmpfs /nix/store/sahdf802xcjdjbx7fx8a2ap3kpr4214i-glibc-2.38-23/etc \
  --symlink /etc/ld.so.conf /nix/store/sahdf802xcjdjbx7fx8a2ap3kpr4214i-glibc-2.38-23/etc/ld.so.conf \
  --symlink /etc/ld.so.cache /nix/store/sahdf802xcjdjbx7fx8a2ap3kpr4214i-glibc-2.38-23/etc/ld.so.cache \
  --ro-bind /nix/store/sahdf802xcjdjbx7fx8a2ap3kpr4214i-glibc-2.38-23/etc/rpc /nix/store/sahdf802xcjdjbx7fx8a2ap3kpr4214i-glibc-2.38-23/etc/rpc \
  --remount-ro /nix/store/sahdf802xcjdjbx7fx8a2ap3kpr4214i-glibc-2.38-23/etc \
  --ro-bind /nix/store/lh084p5vkxi5g567dhsbpijipfjmn35b-bottles-fhs/usr /usr \
  --ro-bind /nix/store/lh084p5vkxi5g567dhsbpijipfjmn35b-bottles-fhs/var /var \
  --ro-bind /nix/store/lh084p5vkxi5g567dhsbpijipfjmn35b-bottles-fhs/etc/alsa /etc/alsa \
  --ro-bind /nix/store/lh084p5vkxi5g567dhsbpijipfjmn35b-bottles-fhs/etc/cups /etc/cups \
  --ro-bind /nix/store/lh084p5vkxi5g567dhsbpijipfjmn35b-bottles-fhs/etc/dbus-1 /etc/dbus-1 \
  --ro-bind /nix/store/lh084p5vkxi5g567dhsbpijipfjmn35b-bottles-fhs/etc/gtk-3.0 /etc/gtk-3.0 \
  --ro-bind /nix/store/lh084p5vkxi5g567dhsbpijipfjmn35b-bottles-fhs/etc/ldap.conf /etc/ldap.conf \
  --ro-bind /nix/store/lh084p5vkxi5g567dhsbpijipfjmn35b-bottles-fhs/etc/ldap.conf.default /etc/ldap.conf.default \
  --ro-bind /nix/store/lh084p5vkxi5g567dhsbpijipfjmn35b-bottles-fhs/etc/login.defs /etc/login.defs \
  --ro-bind /nix/store/lh084p5vkxi5g567dhsbpijipfjmn35b-bottles-fhs/etc/mtab /etc/mtab \
  --ro-bind /nix/store/lh084p5vkxi5g567dhsbpijipfjmn35b-bottles-fhs/etc/pam.d /etc/pam.d \
  --ro-bind /nix/store/lh084p5vkxi5g567dhsbpijipfjmn35b-bottles-fhs/etc/pkcs11 /etc/pkcs11 \
  --ro-bind /nix/store/lh084p5vkxi5g567dhsbpijipfjmn35b-bottles-fhs/etc/profile /etc/profile \
  --ro-bind /nix/store/lh084p5vkxi5g567dhsbpijipfjmn35b-bottles-fhs/etc/profile.d /etc/profile.d \
  --ro-bind /nix/store/lh084p5vkxi5g567dhsbpijipfjmn35b-bottles-fhs/etc/sane.d /etc/sane.d \
  --ro-bind /nix/store/lh084p5vkxi5g567dhsbpijipfjmn35b-bottles-fhs/etc/schema /etc/schema \
  --ro-bind /nix/store/lh084p5vkxi5g567dhsbpijipfjmn35b-bottles-fhs/etc/slapd.conf /etc/slapd.conf \
  --ro-bind /nix/store/lh084p5vkxi5g567dhsbpijipfjmn35b-bottles-fhs/etc/slapd.conf.default /etc/slapd.conf.default \
  --ro-bind /nix/store/lh084p5vkxi5g567dhsbpijipfjmn35b-bottles-fhs/etc/slapd.ldif /etc/slapd.ldif \
  --ro-bind /nix/store/lh084p5vkxi5g567dhsbpijipfjmn35b-bottles-fhs/etc/slapd.ldif.default /etc/slapd.ldif.default \
  --ro-bind /nix/store/lh084p5vkxi5g567dhsbpijipfjmn35b-bottles-fhs/etc/systemd /etc/systemd \
  --ro-bind /nix/store/lh084p5vkxi5g567dhsbpijipfjmn35b-bottles-fhs/etc/udev /etc/udev \
  --ro-bind /nix/store/lh084p5vkxi5g567dhsbpijipfjmn35b-bottles-fhs/etc/xinetd.d /etc/xinetd.d \
  --ro-bind-try /etc/nix /etc/nix \
  --ro-bind-try /etc/zshenv /etc/zshenv \
  --ro-bind-try /etc/zshrc /etc/zshrc \
  --ro-bind-try /etc/zinputrc /etc/zinputrc \
  --ro-bind-try /etc/zprofile /etc/zprofile \
  --ro-bind-try /etc/passwd /etc/passwd \
  --ro-bind-try /etc/group /etc/group \
  --ro-bind-try /etc/shadow /etc/shadow \
  --ro-bind-try /etc/resolv.conf /etc/resolv.conf \
  --ro-bind-try /etc/profiles /etc/profiles \
  --ro-bind-try /etc/sudoers /etc/sudoers \
  --ro-bind-try /etc/sudoers.d /etc/sudoers.d \
  --ro-bind-try /etc/machine-id /etc/machine-id \
  --ro-bind-try /etc/asound.conf /etc/asound.conf \
  --ro-bind-try /etc/ssl/certs /etc/ssl/certs \
  --ro-bind-try /etc/ca-certificates /etc/ca-certificates \
  --ro-bind-try /etc/pki /etc/pki \
  --symlink usr/bin /bin \
  --symlink usr/lib /lib \
  --symlink usr/lib32 /lib32 \
  --symlink usr/lib64 /lib64 \
  --symlink usr/sbin /sbin \
  --symlink /nix/store/lxd4nlxpk69ca03iwgjd0rgsh5i58nyg-etc/etc /etc/static \
  --symlink /etc/static/shells /etc/shells \
  --symlink /etc/static/bashrc /etc/bashrc \
  --symlink /etc/static/hosts /etc/hosts \
  --symlink /etc/static/nsswitch.conf /etc/nsswitch.conf \
  --symlink /etc/zoneinfo/Europe/Moscow /etc/localtime \
  --symlink /etc/static/zoneinfo /etc/zoneinfo \
  --symlink /etc/static/os-release /etc/os-release \
  --symlink /etc/static/fonts /etc/fonts \
  --bind /boot /boot \
  --bind /home /home \
  --bind /mnt /mnt \
  --bind /root /root \
  --bind /run /run \
  --bind /srv /srv \
  --bind /sys /sys \
  --bind /tmp /tmp \
  --tmpfs /tmp/.X11-unix \
  --ro-bind-try /tmp/.X11-unix/X0 /tmp/.X11-unix/X0 /nix/store/dp0x9wnh3d4qvlhdhj0gz81msms5vsfw-bottles-init
```
Here's the wrapper command after
```
/nix/store/yv597q0sklzanqxckc4q1jgcs0nqsknb-bubblewrap-0.8.0/bin/bwrap \
  --dev-bind /dev /dev \
  --proc /proc \
  --chdir /home/paveloom/Repositories/paveloom/nixpkgs-env/nixpkgs \
  --die-with-parent \
  --ro-bind /nix /nix \
  --tmpfs /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/etc \
  --symlink /etc/ld.so.conf /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/etc/ld.so.conf \
  --symlink /etc/ld.so.cache /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/etc/ld.so.cache \
  --ro-bind /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/etc/rpc /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/etc/rpc \
  --remount-ro /nix/store/gqghjch4p1s69sv4mcjksb2kb65rwqjy-glibc-2.38-23/etc \
  --tmpfs /nix/store/sahdf802xcjdjbx7fx8a2ap3kpr4214i-glibc-2.38-23/etc \
  --symlink /etc/ld.so.conf /nix/store/sahdf802xcjdjbx7fx8a2ap3kpr4214i-glibc-2.38-23/etc/ld.so.conf \
  --symlink /etc/ld.so.cache /nix/store/sahdf802xcjdjbx7fx8a2ap3kpr4214i-glibc-2.38-23/etc/ld.so.cache \
  --ro-bind /nix/store/sahdf802xcjdjbx7fx8a2ap3kpr4214i-glibc-2.38-23/etc/rpc /nix/store/sahdf802xcjdjbx7fx8a2ap3kpr4214i-glibc-2.38-23/etc/rpc \
  --remount-ro /nix/store/sahdf802xcjdjbx7fx8a2ap3kpr4214i-glibc-2.38-23/etc \
  --ro-bind /nix/store/3008mnclf7vz18j6r8r41bi0nkw9562x-bottles-fhs/usr /usr \
  --ro-bind /nix/store/3008mnclf7vz18j6r8r41bi0nkw9562x-bottles-fhs/var /var \
  --ro-bind /nix/store/3008mnclf7vz18j6r8r41bi0nkw9562x-bottles-fhs/etc/pam.d /etc/pam.d \
  --ro-bind-try /etc/nix /etc/nix \
  --ro-bind-try /etc/zshenv /etc/zshenv \
  --ro-bind-try /etc/zshrc /etc/zshrc \
  --ro-bind-try /etc/zinputrc /etc/zinputrc \
  --ro-bind-try /etc/zprofile /etc/zprofile \
  --ro-bind-try /etc/passwd /etc/passwd \
  --ro-bind-try /etc/group /etc/group \
  --ro-bind-try /etc/shadow /etc/shadow \
  --ro-bind-try /etc/resolv.conf /etc/resolv.conf \
  --ro-bind-try /etc/profiles /etc/profiles \
  --ro-bind-try /etc/sudoers /etc/sudoers \
  --ro-bind-try /etc/sudoers.d /etc/sudoers.d \
  --ro-bind-try /etc/machine-id /etc/machine-id \
  --ro-bind-try /etc/asound.conf /etc/asound.conf \
  --ro-bind-try /etc/ssl/certs /etc/ssl/certs \
  --ro-bind-try /etc/ca-certificates /etc/ca-certificates \
  --ro-bind-try /etc/pki /etc/pki \
  --symlink usr/bin /bin \
  --symlink usr/lib /lib \
  --symlink usr/lib32 /lib32 \
  --symlink usr/lib64 /lib64 \
  --symlink usr/sbin /sbin \
  --symlink /nix/store/lfs5mavcqc6rwk51ycirpir3n6ml8bg3-bottles-usr-target/etc/alsa /etc/alsa \
  --symlink /nix/store/lfs5mavcqc6rwk51ycirpir3n6ml8bg3-bottles-usr-target/etc/cups /etc/cups \
  --symlink /nix/store/lfs5mavcqc6rwk51ycirpir3n6ml8bg3-bottles-usr-target/etc/dbus-1 /etc/dbus-1 \
  --symlink /nix/store/lfs5mavcqc6rwk51ycirpir3n6ml8bg3-bottles-usr-target/etc/gtk-3.0 /etc/gtk-3.0 \
  --symlink /nix/store/lfs5mavcqc6rwk51ycirpir3n6ml8bg3-bottles-usr-target/etc/ldap.conf /etc/ldap.conf \
  --symlink /nix/store/lfs5mavcqc6rwk51ycirpir3n6ml8bg3-bottles-usr-target/etc/ldap.conf.default /etc/ldap.conf.default \
  --symlink /nix/store/lfs5mavcqc6rwk51ycirpir3n6ml8bg3-bottles-usr-target/etc/login.defs /etc/login.defs \
  --symlink /nix/store/lfs5mavcqc6rwk51ycirpir3n6ml8bg3-bottles-usr-target/etc/mtab /etc/mtab \
  --symlink /nix/store/lfs5mavcqc6rwk51ycirpir3n6ml8bg3-bottles-usr-target/etc/pkcs11 /etc/pkcs11 \
  --symlink /nix/store/lfs5mavcqc6rwk51ycirpir3n6ml8bg3-bottles-usr-target/etc/profile /etc/profile \
  --symlink /nix/store/lfs5mavcqc6rwk51ycirpir3n6ml8bg3-bottles-usr-target/etc/profile.d /etc/profile.d \
  --symlink /nix/store/lfs5mavcqc6rwk51ycirpir3n6ml8bg3-bottles-usr-target/etc/sane.d /etc/sane.d \
  --symlink /nix/store/lfs5mavcqc6rwk51ycirpir3n6ml8bg3-bottles-usr-target/etc/schema /etc/schema \
  --symlink /nix/store/lfs5mavcqc6rwk51ycirpir3n6ml8bg3-bottles-usr-target/etc/slapd.conf /etc/slapd.conf \
  --symlink /nix/store/lfs5mavcqc6rwk51ycirpir3n6ml8bg3-bottles-usr-target/etc/slapd.conf.default /etc/slapd.conf.default \
  --symlink /nix/store/lfs5mavcqc6rwk51ycirpir3n6ml8bg3-bottles-usr-target/etc/slapd.ldif /etc/slapd.ldif \
  --symlink /nix/store/lfs5mavcqc6rwk51ycirpir3n6ml8bg3-bottles-usr-target/etc/slapd.ldif.default /etc/slapd.ldif.default \
  --symlink /nix/store/lfs5mavcqc6rwk51ycirpir3n6ml8bg3-bottles-usr-target/etc/systemd /etc/systemd \
  --symlink /nix/store/lfs5mavcqc6rwk51ycirpir3n6ml8bg3-bottles-usr-target/etc/udev /etc/udev \
  --symlink /nix/store/lfs5mavcqc6rwk51ycirpir3n6ml8bg3-bottles-usr-target/etc/xinetd.d /etc/xinetd.d \
  --symlink /nix/store/lxd4nlxpk69ca03iwgjd0rgsh5i58nyg-etc/etc /etc/static \
  --symlink /etc/static/shells /etc/shells \
  --symlink /etc/static/bashrc /etc/bashrc \
  --symlink /etc/static/hosts /etc/hosts \
  --symlink /etc/static/nsswitch.conf /etc/nsswitch.conf \
  --symlink /etc/zoneinfo/Europe/Moscow /etc/localtime \
  --symlink /etc/static/zoneinfo /etc/zoneinfo \
  --symlink /etc/static/os-release /etc/os-release \
  --symlink /etc/static/fonts /etc/fonts \
  --bind /boot /boot \
  --bind /home /home \
  --bind /mnt /mnt \
  --bind /root /root \
  --bind /run /run \
  --bind /srv /srv \
  --bind /sys /sys \
  --bind /tmp /tmp \
  --tmpfs /tmp/.X11-unix \
  --ro-bind-try /tmp/.X11-unix/X0 /tmp/.X11-unix/X0 /nix/store/dp0x9wnh3d4qvlhdhj0gz81msms5vsfw-bottles-init
```
