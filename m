From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: replace wpa_supplicant with iwd in the (minimal) iso image
Date: Wed, 02 Dec 2020 07:34:35 +0000
Message-ID: <105560.c737050862@nixpkgs.nixlore.dev>
In-Reply-To: <105560@nixpkgs.nixlore.dev>
References: <105560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105560#issuecomment-737050862
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also there is also the size argument to be had, where `wpa_supplicant` comes in at just 3M from what I can tell.
>
> ```
> ❯ nix path-info -s /nix/store/1lv02j5dc9h8x889k4rhqqhx3d8clg6j-wpa_supplicant-2.9
> /nix/store/1lv02j5dc9h8x889k4rhqqhx3d8clg6j-wpa_supplicant-2.9	    3172864
> ```
`nix path-info -s nixpkgs#iwd` gives me
> /nix/store/6h52jc4c9x40smf5nsqfv3ybwha9z48w-iwd-1.9	    1974072

which is 1.9M..
But that's without libs, so not a very good comparison anyway.
 `iwd` was meant to be used on embedded systems and generally tries to reuse kernel features and introduce as few dependencies on external libraries as possible.

This is the runtime closure of `iwd` after ~~#105559~~ #105666

attr-2.4.48
acl-2.2.53
iwd-1.9
readline-6.3p08
coreutils-8.32
glibc-2.32
libidn2-2.3.0
ell-0.33
libunistring-0.9.10
ncurses-6.2

an this is the list for `wpa_supplicant`:

attr-2.4.48
libssh2-1.9.0
glibc-2.32-bin
readline-7.0p5
linux-pam-1.3.1
util-linux-2.36
libtasn1-4.16.0
acl-2.2.53
unbound-1.12.0-lib
pcre2-10.35
libICE-1.0.10
libxcb-1.14
bash-4.4-p23
gcc-9.3.0-lib
gnutls-3.6.15
zlib-1.2.11
lz4-1.9.3
readline-6.3p08
dbus-1.12.20-lib
coreutils-8.32
kmod-27
libnfnetlink-1.0.1
bzip2-1.0.6.0.1
glibc-2.32
gzip-1.10
libkrb5-1.18
cryptsetup-2.3.4
libX11-1.6.12
libnftnl-1.1.8
kexec-tools-2.0.20
gnupg-2.2.23
util-linux-2.36-bin
libnl-3.5.0
libffi-3.3
systemd-246.6
libmnl-1.0.4
libgpg-error-1.38
libidn2-2.3.0
libassuan-2.5.4
nettle-3.6
pcsclite-1.9.0-bin
iptables-1.8.6
curl-7.73.0
systemd-minimal-246.6
audit-2.8.5
nghttp2-1.41.0-lib
cracklib-2.9.7
gnutar-1.32
openssl-1.1.1h
libpcap-1.9.1
bash-interactive-4.4-p23
dns-root-data-2019-01-11
libnetfilter_conntrack-1.0.8
db-4.8.30
libunistring-0.9.10
p11-kit-0.23.21
kbd-2.0.4
libcap-2.44-lib
shadow-4.8.1
ncurses-6.2
wpa_supplicant-2.9
libapparmor-2.13.5
lvm2-2.03.10-lib
libXau-1.0.9
libXdmcp-1.1.3
gmp-6.2.0
keyutils-1.6.3-lib
libmicrohttpd-0.9.71
bzip2-1.0.6.0.1-bin
libseccomp-2.5.0-lib
json-c-0.15
libSM-1.2.3
xz-5.2.5
pcsclite-1.9.0
libgcrypt-1.8.7
popt-1.16
libevent-2.1.12
