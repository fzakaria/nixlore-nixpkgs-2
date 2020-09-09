From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 20.09 rebuild fails, manual-combined.drv' failed with exit code 3
Date: Wed, 09 Sep 2020 12:19:27 +0000
Message-ID: <97533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97533
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
```
[root@zipper:~]# nixos-rebuild switch
building Nix...
building the system configuration...
trace: warning: The option `i18n.consoleKeyMap' defined in `/root/nixos/services/localization.nix' has been renamed to `console.keyMap'.
trace: warning: The option `i18n.consoleFont' defined in `/root/nixos/services/localization.nix' has been renamed to `console.font'.
these derivations will be built:
  /nix/store/0a4197a8k97m3y4dfgrxcg18f4p182xd-unit-script-xrdp-pre-start.drv
  /nix/store/0asi9bwdhsycsk3pv7d6r98abx35yhy3-unit-fail2ban.service.drv
  /nix/store/2n94x74x1mva1c0z6b66kwnbli397pyp-xrdp.conf.drv
  /nix/store/0q8vpw5q083y9v5cwii45c4cbs9n17n0-unit-xrdp-sesman.service.drv
  /nix/store/43gxx1hv6y54k76g7am8xiddflpi3iyc-extra-utils.drv
  /nix/store/121xj97np7angmv75lj2gfmvz82q2gd3-link-units.drv
  /nix/store/l5af1qhydy6v11pnasmyw0703r6v3h4w-manual-combined.drv
  /nix/store/ynwxrgbkfrf93g1fbq0hk05fm8djrpl4-manual-olinkdb.drv
  /nix/store/mhqpqw81n2v23i1pdvmc0884ys1hckln-man-pages.drv
  /nix/store/965p7xhb8pzf5h52v4k2ahjn4zqxcs3y-home-manager-path.drv
  /nix/store/lwb19j47db3ckxy9z90ikrc64vpc3lq8-hm_fontconfigconf.d10hmfonts.conf.drv
  /nix/store/vhaj9j8bv41wh5xmi8ga43xh47p5gh3n-hm_.profile.drv
  /nix/store/48xpswhq41872q5zc6zzbkpmpnr5kv8q-home-manager-files.drv
  /nix/store/19fviykrls5534h2wk6wrgkp7iqydv1c-home-manager-generation.drv
  /nix/store/25vvvlsz04jqv4zr4fjylvdicc263rx1-unit-docker-prune.service.drv
  /nix/store/hcywcxmnrswixci3n7n7akd244w3wrc9-appimage-run-fhs.drv
  /nix/store/53ygxlgpq5m5yjiigzgjwab57xil53cm-appimage-run-init.drv
  /nix/store/l99jzzd4jmlg94dgj2lkb2vavc45s16y-appimage-run.drv
  /nix/store/hwvbapvws6s4zc7h0xwy0c6s4wlsf5gg-system-path.drv
  /nix/store/31n53ncfnsydj5dngc4vf9m3jkc5br3n-dbus-1.drv
  /nix/store/37xlsmaprxqdz3n7ikc9qkf0zx4ffhrk-unit-script-vboxnet0-start.drv
  /nix/store/3pvdxynx91pgshbx3yis75vhc8b95x6p-unit-script-nix-gc-start.drv
  /nix/store/42gylxjg6gd90qmw8fa7l4cmn8s43kqq-unit-systemd-fsck-.service.drv
  /nix/store/hz9234128vmjlzsbjvwspghla5dx4s1d-unit-script-network-addresses-vboxnet0-pre-stop.drv
  /nix/store/x73p6s71j169ji0ibclb37889n5skawh-unit-script-network-addresses-vboxnet0-start.drv
  /nix/store/4i6idnsi8mm178ccpiqj3zqzfh5gmvm7-unit-network-addresses-vboxnet0.service.drv
  /nix/store/54sg3czkb8zqdaxzxx2ag74cfcndxl50-udev-rules.drv
  /nix/store/5lhl1a97bjijddxswayw8araj9c90r1y-unit-xrdp.service.drv
  /nix/store/mg1wxmcdmvvmfh9ja28v1cv85cs7crhp-unit-script-network-local-commands-start.drv
  /nix/store/7v3z93jclrqip7qwn61r1vgrfw84psgg-unit-network-local-commands.service.drv
  /nix/store/8rm91s9c2is54253n9kj5kqmiy84r357-unit-systemd-remount-fs.service.drv
  /nix/store/8wqxjc5pf38xw5hmpcvgbynp70h0i583-unit-systemd-modules-load.service.drv
  /nix/store/9gvwspksr5ynkbrg6b346visgsvx76nb-unit-systemd-sysctl.service.drv
  /nix/store/9nan3233bglb6byc5ilsib4p7kvdnz3q-unit-accounts-daemon.service.drv
  /nix/store/9s0mkq4lgvzk7sijhly592n2n3wn7cc0-unit-polkit.service.drv
  /nix/store/xmzqk7hjah5s23l8qzx26cmd88yjrafy-unit-script-vnstat-pre-start.drv
  /nix/store/b5dkhyrkcih43jc34w7xbff2a6vr5sav-unit-vnstat.service.drv
  /nix/store/b5psl0qlb6lc9wc1cg9kvgclzpjsaad5-unit-dbus.service.drv
  /nix/store/bly552sa1hyd66r5zjccrwm1cmgk1rfh-unit-systemd-vconsole-setup.service.drv
  /nix/store/cjlgr1bl2c8p4yhb55lirqywz8822cx5-unit-systemd-update-utmp.service.drv
  /nix/store/d64yhllsm6hmxkxrfx8ywi8wpvhqbh2i-unit-libvirtd-config.service.drv
  /nix/store/fiq32wy22ngh49nh7c9b98kkl3qc4y6y-unit-systemd-user-sessions.service.drv
  /nix/store/ghqd6ln50w7qhc2fgyw9jvg5vila07pk-unit-virtlockd.socket.drv
  /nix/store/gjf6ii91gm4r76m8mayldbz4dhysdgrv-unit-systemd-importd.service.drv
  /nix/store/h5rn45gs2k5mjbbrris8yxbdjk91pm5s-unit-systemd-timedated.service.drv
  /nix/store/i3wl3ngdqv0i6hgbm59gfj64ak72x5ry-unit-systemd-timesyncd.service.drv
  /nix/store/i8msps1c360f0fc3sxj10m996srqk49g-unit-virtlockd.service.drv
  /nix/store/ip3m3zc88agzvw3zyrl6dzp88fqxk0mb-unit-network-addresses-enp4s0.service.drv
  /nix/store/ivbqvd7bwsa1i5i9rdx71npsmcz14gap-unit-systemd-random-seed.service.drv
  /nix/store/8yszjh7c3zp6pfhxp2m73d1n391ms9x4-unit-script-pre-sleep-start.drv
  /nix/store/j1c9qzsyzz54gcnl76maqyb4myk9m1fr-unit-pre-sleep.service.drv
  /nix/store/kbafx47hmw6yp69f5zg61vnzqq8yf056-unit-virtlogd.socket.drv
  /nix/store/l7871wjaq5c7p0mrvxz6szgcbc6h5p82-unit-systemd-ask-password-plymouth.path.drv
  /nix/store/92kxc8zi3pw7i41ry4pf6jxfgh8vn0ji-unit-script-prepare-kexec-start.drv
  /nix/store/ld7c6wj3ggf41jazs83hn9mmbxz896d3-unit-prepare-kexec.service.drv
  /nix/store/lkqazy0jn4s1w4c9hqfsqpa26y3gli03-unit-systemd-logind.service.drv
  /nix/store/lx6kpdb3vnika80xqdvpvvicpigia4lp-unit-user-.service.drv
  /nix/store/m8smnrrpad79xj6swsy8v3kac5vb93vm-unit-systemd-nspawn-.service.drv
  /nix/store/mbg5xn516h6fx6lw3rr1iv0cx2s0afng-unit-virtlogd.service.drv
  /nix/store/mkd3gc0d45hlsjngbizz2wi0mhph00sg-unit-systemd-journald.service.drv
  /nix/store/fdqdy58007vsfqjw068f8z89lz87k909-activate-davidak.drv
  /nix/store/ndhqg0b07qniab86gyypqgaf9qrfg9h9-unit-home-manager-davidak.service.drv
  /nix/store/ngzs3k593dgkkv92vfgzpg99ynw0sq4m-unit-nix-gc.service.drv
  /nix/store/nkc2q6h6wfmdxhd5v9sp8h9mqq45z7sx-unit-systemd-backlight-.service.drv
  /nix/store/pbj4sch7hqm55gnc9hrf55l439wpi814-unit-systemd-journal-flush.service.drv
  /nix/store/pgp59zz29kmck3fbzw6ygmmpqlmabfsn-unit-systemd-resolved.service.drv
  /nix/store/pvas1rw9j35hkl4c1iqg41ny15sp6h15-unit-systemd-journal-gatewayd.socket.drv
  /nix/store/kv20wvgsh72l6smbidq8dh19a5r7f2g7-unit-script-network-setup-start.drv
  /nix/store/qcw7xyzddvhazm5wvq76i0siqly727in-unit-network-setup.service.drv
  /nix/store/xakpldzxr47ql6c5j72g0fhg459yb57r-unit-script-post-resume-start.drv
  /nix/store/qflgqjfhldcf86yg6apdmw2w8rvzv5lh-unit-post-resume.service.drv
  /nix/store/d8lx9p8y2kigwbgribzisxwlcg1s5j2f-unit-script-sshd-pre-start.drv
  /nix/store/rqm2fq9hd0s70vnywa2hsy6r8anhwx9g-unit-sshd.service.drv
  /nix/store/s4mv2s8cf1ibh34sk8yynqyrziqzklkc-unit-systemd-udev-settle.service.drv
  /nix/store/wl1kpjjn4zy9ab86g6k3gkp1n4ha0jf0-unit-user-runtime-dir-.service.drv
  /nix/store/jdppbb0br5cnzb9sixvbsmdgsxj3xv8w-unit-script-vboxnet0-post-stop.drv
  /nix/store/x7lyxjalif35iv7dc3vvl3z8il2sksmn-unit-vboxnet0.service.drv
  /nix/store/bv1clc6n7vvwn37gzsihkl1d4gvkf4hz-unit-script-postfix-pre-start.drv
  /nix/store/xgp5jf1vig6w88ii5rqw0hv51p5gm1xb-unit-postfix.service.drv
  /nix/store/yxypvmnnpsvm9sv9h8iz2m2q49g59qap-unit-systemd-udevd.service.drv
  /nix/store/zbz35k1dp5y09n8z86a04840cd8dplhp-unit-systemd-ask-password-plymouth.service.drv
  /nix/store/5mkz9iv66qdi0a60c3yyya51ppkcd1pl-system-units.drv
  /nix/store/6792wz4xgavlsf42rws2p4izgxsi36gp-unit-dbus.service.drv
  /nix/store/h5qfdq5mcp110zi9ff85pm10b025ll7f-user-environment.drv
  /nix/store/r12lqxbq6jd7klnvzq3bkzcz7ls9n05n-linux-5.4.62-modules-shrunk.drv
  /nix/store/k1b10bdx2ig93v8fdkvb4yxvcq4ln8g1-stage-1-init.sh.drv
  /nix/store/ki4wwm5wbrs1ch23kj9fwkl8j9ybm53b-initrd-linux-5.4.62.drv
  /nix/store/yyrgkmc3akawzrjc313jlk84fjz0hy72-unit-script-nixos-activation-start.drv
  /nix/store/za4lidwdlq77cyjlsqp4yscgb7bfbjql-unit-nixos-activation.service.drv
  /nix/store/s4hrd7x7dsmpyfwi00w37csnpgrcgl1a-user-units.drv
  /nix/store/qpngrwgwfbxp0hk8g059sdy6smx0r21r-etc.drv
  /nix/store/lrgsjys0svscyxj1g1zr7v0800x1i5ny-nixos-system-zipper-20.09pre242769.61525137fd1.drv
building '/nix/store/25vvvlsz04jqv4zr4fjylvdicc263rx1-unit-docker-prune.service.drv'...
building '/nix/store/0asi9bwdhsycsk3pv7d6r98abx35yhy3-unit-fail2ban.service.drv'...
building '/nix/store/d64yhllsm6hmxkxrfx8ywi8wpvhqbh2i-unit-libvirtd-config.service.drv'...
building '/nix/store/ip3m3zc88agzvw3zyrl6dzp88fqxk0mb-unit-network-addresses-enp4s0.service.drv'...
building '/nix/store/l7871wjaq5c7p0mrvxz6szgcbc6h5p82-unit-systemd-ask-password-plymouth.path.drv'...
building '/nix/store/zbz35k1dp5y09n8z86a04840cd8dplhp-unit-systemd-ask-password-plymouth.service.drv'...
building '/nix/store/nkc2q6h6wfmdxhd5v9sp8h9mqq45z7sx-unit-systemd-backlight-.service.drv'...
building '/nix/store/gjf6ii91gm4r76m8mayldbz4dhysdgrv-unit-systemd-importd.service.drv'...
building '/nix/store/hcywcxmnrswixci3n7n7akd244w3wrc9-appimage-run-fhs.drv'...
building '/nix/store/43gxx1hv6y54k76g7am8xiddflpi3iyc-extra-utils.drv'...
building '/nix/store/r12lqxbq6jd7klnvzq3bkzcz7ls9n05n-linux-5.4.62-modules-shrunk.drv'...
building '/nix/store/l5af1qhydy6v11pnasmyw0703r6v3h4w-manual-combined.drv'...
building '/nix/store/hz9234128vmjlzsbjvwspghla5dx4s1d-unit-script-network-addresses-vboxnet0-pre-stop.drv'...
building '/nix/store/x73p6s71j169ji0ibclb37889n5skawh-unit-script-network-addresses-vboxnet0-start.drv'...
building '/nix/store/mg1wxmcdmvvmfh9ja28v1cv85cs7crhp-unit-script-network-local-commands-start.drv'...
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/[' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/['
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/[[' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/[['
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/acpid' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/acpid'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/add-shell' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/add-shell'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/addgroup' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/addgroup'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/adduser' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/adduser'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/adjtimex' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/adjtimex'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/arch' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/arch'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/arp' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/arp'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/arping' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/arping'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/ash' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/ash'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/awk' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/awk'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/base64' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/base64'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/basename' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/basename'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/bc' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/bc'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/beep' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/beep'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/blkdiscard' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/blkdiscard'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/blkid' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/blkid'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/blockdev' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/blockdev'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/bootchartd' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/bootchartd'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/brctl' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/brctl'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/bunzip2' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/bunzip2'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/busybox' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/busybox'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/bzcat' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/bzcat'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/bzip2' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/bzip2'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/cal' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/cal'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/cat' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/cat'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/chat' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/chat'
kernel version is 5.4.62
root module: uhci_hcd
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/usb/common/usb-common.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/usb/core/usbcore.ko.xz
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/usb/common/usb-common.ko.xz
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/usb/core/usbcore.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/usb/host/ehci-hcd.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/usb/host/ehci-pci.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/usb/host/uhci-hcd.ko.xz
root module: ehci_pci
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/usb/common/usb-common.ko.xz
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/usb/core/usbcore.ko.xz
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/usb/host/ehci-hcd.ko.xz
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/usb/host/ehci-pci.ko.xz
root module: ata_piix
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/scsi/scsi_mod.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/ata/libata.ko.xz
building '/nix/store/kv20wvgsh72l6smbidq8dh19a5r7f2g7-unit-script-network-setup-start.drv'...
building '/nix/store/3pvdxynx91pgshbx3yis75vhc8b95x6p-unit-script-nix-gc-start.drv'...
building '/nix/store/yyrgkmc3akawzrjc313jlk84fjz0hy72-unit-script-nixos-activation-start.drv'...
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/chattr' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/chattr'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/chgrp' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/chgrp'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/chmod' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/chmod'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/chown' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/chown'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/chpasswd' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/chpasswd'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/chpst' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/chpst'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/chroot' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/chroot'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/chrt' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/chrt'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/chvt' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/chvt'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/cksum' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/cksum'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/clear' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/clear'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/cmp' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/cmp'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/comm' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/comm'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/conspy' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/conspy'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/cp' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/cp'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/cpio' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/cpio'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/crond' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/crond'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/crontab' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/crontab'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/cryptpw' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/cryptpw'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/cttyhack' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/cttyhack'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/cut' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/cut'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/date' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/date'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/dc' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/dc'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/dd' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/dd'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/deallocvt' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/deallocvt'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/delgroup' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/delgroup'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/deluser' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/deluser'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/depmod' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/depmod'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/devmem' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/devmem'
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/ata/ata_piix.ko.xz
root module: usbhid
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/usb/common/usb-common.ko.xz
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/usb/core/usbcore.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/hid/hid.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/hid/usbhid/usbhid.ko.xz
root module: usb_storage
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/usb/common/usb-common.ko.xz
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/usb/core/usbcore.ko.xz
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/scsi/scsi_mod.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/usb/storage/usb-storage.ko.xz
root module: sd_mod
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/scsi/scsi_mod.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/scsi/sd_mod.ko.xz
root module: md_mod
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/md/md-mod.ko.xz
root module: raid0
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/md/md-mod.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/md/raid0.ko.xz
root module: raid1
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/md/md-mod.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/md/raid1.ko.xz
root module: raid10
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/md/md-mod.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/md/raid10.ko.xz
root module: raid456
building '/nix/store/4i6idnsi8mm178ccpiqj3zqzfh5gmvm7-unit-network-addresses-vboxnet0.service.drv'...
building '/nix/store/xakpldzxr47ql6c5j72g0fhg459yb57r-unit-script-post-resume-start.drv'...
building '/nix/store/bv1clc6n7vvwn37gzsihkl1d4gvkf4hz-unit-script-postfix-pre-start.drv'...
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/df' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/df'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/dhcprelay' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/dhcprelay'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/diff' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/diff'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/dirname' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/dirname'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/dmesg' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/dmesg'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/dnsd' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/dnsd'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/dnsdomainname' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/dnsdomainname'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/dos2unix' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/dos2unix'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/dpkg' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/dpkg'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/dpkg-deb' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/dpkg-deb'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/du' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/du'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/dumpkmap' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/dumpkmap'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/dumpleases' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/dumpleases'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/echo' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/echo'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/ed' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/ed'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/egrep' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/egrep'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/eject' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/eject'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/env' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/env'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/envdir' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/envdir'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/envuidgid' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/envuidgid'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/ether-wake' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/ether-wake'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/expand' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/expand'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/expr' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/expr'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/factor' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/factor'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/fakeidentd' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/fakeidentd'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/fallocate' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/fallocate'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/false' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/false'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/fatattr' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/fatattr'
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/arch/x86/crypto/crc32c-intel.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/crypto/crc32c_generic.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/lib/libcrc32c.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/lib/raid6/raid6_pq.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/crypto/xor.ko.xz
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/md/md-mod.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/crypto/async_tx/async_tx.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/crypto/async_tx/async_xor.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/crypto/async_tx/async_pq.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/crypto/async_tx/async_memcpy.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/crypto/async_tx/async_raid6_recov.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/md/raid456.ko.xz
root module: ext2
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/fs/mbcache.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/fs/ext2/ext2.ko.xz
root module: ext4
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/fs/jbd2/jbd2.ko.xz
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/fs/mbcache.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/lib/crc16.ko.xz
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/arch/x86/crypto/crc32c-intel.ko.xz
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/crypto/crc32c_generic.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/fs/ext4/ext4.ko.xz
root module: ahci
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/scsi/scsi_mod.ko.xz
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/ata/libata.ko.xz

/nix/store/ypag5j9a8gf1flv0za65jga2v28xzk8f-manual-combined/manual-combined.xml:11713: element xref: validity error : IDREF attribute linkend references an unknown ID "opt-home.file._name__.source"
 11709  <simpara>This release has the following notable changes:</simpara>
 11710  <itemizedlist>
 11711  <listitem>
 11712  <simpara>
 11713  The <xref linkend="opt-home.file._name__.source"/> option now allows source files to be
 11714  hidden, that is, having a name starting with the <literal>.</literal> character. It
 11715  also allows the source file name to contain characters not typically

/nix/store/ypag5j9a8gf1flv0za65jga2v28xzk8f-manual-combined/manual-combined.xml fails to validate
building '/nix/store/7v3z93jclrqip7qwn61r1vgrfw84psgg-unit-network-local-commands.service.drv'...
building '/nix/store/qcw7xyzddvhazm5wvq76i0siqly727in-unit-network-setup.service.drv'...
building '/nix/store/ngzs3k593dgkkv92vfgzpg99ynw0sq4m-unit-nix-gc.service.drv'...
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/fbset' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/fbset'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/fbsplash' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/fbsplash'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/fdflush' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/fdflush'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/fdformat' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/fdformat'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/fdisk' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/fdisk'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/fgconsole' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/fgconsole'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/fgrep' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/fgrep'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/find' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/find'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/findfs' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/findfs'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/flock' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/flock'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/fold' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/fold'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/free' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/free'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/freeramdisk' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/freeramdisk'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/fsck' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/fsck'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/fsck.minix' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/fsck.minix'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/fsfreeze' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/fsfreeze'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/fstrim' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/fstrim'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/fsync' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/fsync'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/ftpd' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/ftpd'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/ftpget' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/ftpget'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/ftpput' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/ftpput'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/fuser' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/fuser'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/getopt' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/getopt'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/getty' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/getty'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/grep' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/grep'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/groups' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/groups'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/gunzip' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/gunzip'
'/nix/store/1fl6vpkv74wzpd9kqp06rv8vc1vzxi7g-busybox-1.31.1/sbin/gzip' -> '/nix/store/s8w0fb4rqxzmqxbvpxwhd37f02bb00fg-extra-utils/bin/gzip'
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/ata/libahci.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/ata/ahci.ko.xz
root module: sata_nv
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/scsi/scsi_mod.ko.xz
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/ata/libata.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/ata/sata_nv.ko.xz
root module: sata_via
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/scsi/scsi_mod.ko.xz
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/ata/libata.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/ata/sata_via.ko.xz
root module: sata_sis
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/scsi/scsi_mod.ko.xz
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/ata/libata.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/ata/pata_sis.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/ata/sata_sis.ko.xz
root module: sata_uli
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/scsi/scsi_mod.ko.xz
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/ata/libata.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/ata/sata_uli.ko.xz
root module: ata_piix
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/scsi/scsi_mod.ko.xz
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/ata/libata.ko.xz
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/ata/ata_piix.ko.xz
root module: pata_marvell
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/scsi/scsi_mod.ko.xz
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/ata/libata.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/ata/pata_marvell.ko.xz
root module: sd_mod
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/scsi/scsi_mod.ko.xz
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/scsi/sd_mod.ko.xz
root module: sr_mod
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/cdrom/cdrom.ko.xz
  dependency already copied: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/scsi/scsi_mod.ko.xz
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/scsi/sr_mod.ko.xz
root module: mmc_block
  copying dependency: /nix/store/gq2m7s73prswr3bdkgkhxcs25cdnj2ay-linux-5.4.62-modules/lib/modules/5.4.62/kernel/drivers/mmc/core/mmc_core.ko.xz
builder for '/nix/store/l5af1qhydy6v11pnasmyw0703r6v3h4w-manual-combined.drv' failed with exit code 3
cannot build derivation '/nix/store/mhqpqw81n2v23i1pdvmc0884ys1hckln-man-pages.drv': 1 dependencies couldn't be built
building '/nix/store/za4lidwdlq77cyjlsqp4yscgb7bfbjql-unit-nixos-activation.service.drv'...
building '/nix/store/qflgqjfhldcf86yg6apdmw2w8rvzv5lh-unit-post-resume.service.drv'...
building '/nix/store/8yszjh7c3zp6pfhxp2m73d1n391ms9x4-unit-script-pre-sleep-start.drv'...
building '/nix/store/92kxc8zi3pw7i41ry4pf6jxfgh8vn0ji-unit-script-prepare-kexec-start.drv'...
cannot build derivation '/nix/store/965p7xhb8pzf5h52v4k2ahjn4zqxcs3y-home-manager-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/h5qfdq5mcp110zi9ff85pm10b025ll7f-user-environment.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qpngrwgwfbxp0hk8g059sdy6smx0r21r-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lrgsjys0svscyxj1g1zr7v0800x1i5ny-nixos-system-zipper-20.09pre242769.61525137fd1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/lrgsjys0svscyxj1g1zr7v0800x1i5ny-nixos-system-zipper-20.09pre242769.61525137fd1.drv' failed
```
**To Reproduce**
Steps to reproduce the behavior:
1. ...
2. ...
3. ...

**Expected behavior**
no fail

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.62, NixOS, 20.03.2910.42674051d12 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"home-manager-20.03, nixos-20.09pre242769.61525137fd1, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97533
