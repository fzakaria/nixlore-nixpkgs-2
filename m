From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Fri, 17 Mar 2023 05:56:13 +0000
Message-ID: <209870.c1473175912@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1473175912
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat please expand to the full jobset.

I have successfully built the entire `release-small` jobset on `x86_64`.

Derivations built successfully:
<pre>
/nix/store/95sxqlvjg4ypb5mvl4ns474p5j7qhlv9-nixos-amazon-image-23.05pre56789.gfedcba-x86_64-linux.drv
/nix/store/v197c4zai2mw3khi1nvg944v8xs21b53-nixos-channel-23.05pre56789.gfedcba.drv
/nix/store/wrk4sifzk7wq38xx77vdxbysa1p19p3j-dummy.drv
/nix/store/8gw3qlckvw7czyd4lka6wxzxqq29s30d-nixos-minimal-23.05pre56789.gfedcba-x86_64-linux.iso.drv
/nix/store/rypww29gfb4zb8b83gdvy1bnj8a6agy6-nixos-manual-html.drv
/nix/store/ivfimn802iar2vqcib2l1g89fdqb92ra-vm-test-run-acme.drv
/nix/store/618qggj255qx1fi7rb4qjcchzr3cfvx2-vm-test-run-boot-bios-cdrom.drv
/nix/store/da6zwn65kx2mgq0k8glih9kjgjmc0j52-vm-test-run-boot-uefi-cdrom.drv
/nix/store/6lg1410ni53jnncgx7vi81f01ma9lhvv-vm-test-run-containers-imperative.drv
/nix/store/l3rgm68k2jmf1ci5w6zak92dkljmhn3y-vm-test-run-containers-ipv4-ipv6.drv
/nix/store/96qm6hqfsisbqkrmlg4dwf0yn0xwwcr9-vm-test-run-firewall.drv
/nix/store/lbc947zy2bnm9ak3l17wa2zmg71i9lwy-vm-test-run-installer-lvm.drv
/nix/store/9ln4ski6j614b00xwcpbl15w848xlsfi-vm-test-run-installer-separateBoot.drv
/nix/store/grjd0lx6jp3rdi5mn1i3y9zb2f4lwzz1-vm-test-run-installer-simple.drv
/nix/store/81ggv503f3wbak1d99kb2vwgln25l32w-vm-test-run-ipv6.drv
/nix/store/w97xg0safc0kf3kvfcknjpsmpzdh26q1-vm-test-run-login.drv
/nix/store/0y1qmnbjqgfylfhx47zsxmi1a4f07af3-vm-test-run-misc.drv
/nix/store/dgkzfjmipdjsbzsqpk63myqrgq03hvv8-vm-test-run-natWithFirewall.drv
/nix/store/j4nhqd8hx70wvlcsylxgf0szf3rg93w3-vm-test-run-natStandalone.drv
/nix/store/18ghglbmh18l46s7yy7pxmzaydhs2lsc-vm-test-run-nfs.drv
/nix/store/17v5a4zs9v37h90hvicyisdr7gcjpwfj-vm-test-run-openssh.drv
/nix/store/0gmhir0nfc4hpfgjf5rqly1ykf4n52rz-vm-test-run-php-8.1.16-fpm-nginx-test.drv
/nix/store/21nnm9j06n51jp9pkkv7sg3f1c8rcvbw-vm-test-run-php-8.1.16-httpd-pcre-jit-test.drv
/nix/store/cs3pikyllx9rb04gfqksp0vdw6jhivib-vm-test-run-predictableInterfaceNames-with-networkd.drv
/nix/store/7qxf80clm5iqqxak72kpzfvk05xnlpgc-vm-test-run-predictableInterfaceNames.drv
/nix/store/gmk36akg09zja4i2ayr0rf56q8706b4h-vm-test-run-unpredictableInterfaceNames-with-networkd.drv
/nix/store/kd248ds6xfn74sfgv74rh940yc8fkaw9-vm-test-run-unpredictableInterfaceNames.drv
/nix/store/vbfrfkmxz9apgjip4xiya4j8x0m0jnhc-vm-test-run-proxy.drv
/nix/store/f4f78qz74qm1hriy7r8m0lwrv0anlh0g-vm-test-run-simple.drv
/nix/store/3gvfs0hg7xasyjqgcdx7ykb2zviss7j3-openjdk-19.0.2+7.drv
/nix/store/bnmvmig9a9y5r1xfhdvdgidl2rcql0dz-nixpkgs-tarball-23.05pre56789.gfedcba.drv
/nix/store/lids55h6lr3px0li58gy45qhsvkgcama-gcc-stageCompare.drv
</pre>

Generated with `instantiate-constitutents.sh` from https://github.com/NixOS/nixpkgs/pull/221540
```
$ git rev-parse HEAD
b4a970e6e2c88094ee42d00b35115f3de84928f4
$ make -j64 -f <(instantiate-constitutents.sh '<nixpkgs/nixos/release-small.nix>' tested 'supportedSystems = ["x86_64-linux"];')
```
Also ran `nix build -f nixos/release-small.nix -L nixos nixpkgs --arg supportedSystems '["x86_64-linux"]'` for all the non-Hydrafied things in `nixos/release-small.nix`.

Currently running
```
make -j64 -f <(instantiate-constitutents.sh '<nixpkgs/nixos/release-combined.nix>' tested 'supportedSystems = ["x86_64-linux"];')
```
Which includes these derivations
<pre>
/nix/store/55z1y0b77i62ck1xfvxxv4dfrh3hr2r8-nixos-amazon-image-23.05pre56789.gfedcba-x86_64-linux.drv
/nix/store/v5m7kfq04niqycww678cjsmm8jbjid41-nixos-channel-23.05pre56789.gfedcba.drv
/nix/store/37ifhg3wcjlh6djgrklar9sm7kpbjgi9-dummy.drv
/nix/store/k64l60i7lz9f0858w3izwpv8glinbmdn-nixos-gnome-23.05pre56789.gfedcba-x86_64-linux.iso.drv
/nix/store/spgmwblqpsil5n36kly7gd3rslw40zg3-nixos-minimal-23.05pre56789.gfedcba-i686-linux.iso.drv
/nix/store/vnmczkxfcyypdpdrqzxcjzwb317bj2xj-nixos-minimal-23.05pre56789.gfedcba-x86_64-linux.iso.drv
/nix/store/d83xqnysdx6kiga0hpzwxjgn97d1sqx8-nixos-plasma5-23.05pre56789.gfedcba-x86_64-linux.iso.drv
/nix/store/lj4jh6r3rfvzp4yk600a4dg9hzvjbah7-nixos-manual-html.drv
/nix/store/4pk9gan0xvxqn00687mskknmbqfzm7hg-nixos-ova-23.05pre56789.gfedcba-x86_64-linux.drv
/nix/store/ivfimn802iar2vqcib2l1g89fdqb92ra-vm-test-run-acme.drv
/nix/store/gk9kkf6sk0d27k6kmgrhqslb76m2hziq-vm-test-run-boot-bios-cdrom.drv
/nix/store/g94r604glda6iy223m84h8p8ifgjdpab-vm-test-run-boot-bios-usb.drv
/nix/store/bamix2y3mssb62680vk4cydfarqa95py-vm-test-run-boot-stage1.drv
/nix/store/0gnz1g0f5gvya5ny3ia3jkqkllwygyx5-vm-test-run-boot-uefi-cdrom.drv
/nix/store/8s36kpfg4fb2g2p68h9a6mbkygy33c93-vm-test-run-boot-uefi-usb.drv
/nix/store/3qvjz6qh99w54c2ygp5xvcrwa7hri7rk-vm-test-run-chromium-stable.drv
/nix/store/rvhp7bl07ahbzkwf1s1hx5v72b3zfb6j-vm-test-run-containers-imperative.drv
/nix/store/8pg9cc9ksy531xhwi6zg6gdgvrh2pypy-vm-test-run-containers-ipv4-ipv6.drv
/nix/store/qjpiw4hrln2lr94wkvb4dzzfs7i894bb-vm-test-run-docker.drv
/nix/store/aqd1wjaknzq47plwrwqlwxpmy2nn291h-vm-test-run-ecryptfs.drv
/nix/store/4k27z7424sy1q2ppb4s81fy0ysdj6xs4-vm-test-run-environment.drv
/nix/store/75481577hpcjx3cl1p767ci6jd1qdp7q-vm-test-run-firefox-esr-102-unwrapped.drv
/nix/store/qzqx3hl6rimfawp9llph8519r7m0409q-vm-test-run-firefox-unwrapped.drv
/nix/store/96qm6hqfsisbqkrmlg4dwf0yn0xwwcr9-vm-test-run-firewall.drv
/nix/store/jjv1byg1cwyh392nkabxlj3fnffa00yr-vm-test-run-fontconfig-default-fonts.drv
/nix/store/mq6m906l17fkdwni2jij4zinp0420hsh-vm-test-run-gnome.drv
/nix/store/f7xvq88xxsvndy6nshasn9m2qzqz5lpc-vm-test-run-gnome-xorg.drv
/nix/store/pkh0vp9h162m67a7mpc1kbpc5vjkm3d0-vm-test-run-hibernate.drv
/nix/store/xby0j5czi9yn3c4n0l3wfpgzkxlln6a6-vm-test-run-i3wm.drv
/nix/store/4r874s7bpvmv5ciz1dgyqsphmki279gp-vm-test-run-installer-btrfsSimple.drv
/nix/store/i1b06r5f0yqf0fwcz71l0xck29pbry3v-vm-test-run-installer-btrfsSubvolDefault.drv
/nix/store/9xb4iyxl4kmsxi3nqj4bgq3hprnm9il5-vm-test-run-installer-btrfsSubvolEscape.drv
/nix/store/9i1v7san7apg6lqn84fb3xzkcgsbxyc6-vm-test-run-installer-btrfsSubvols.drv
/nix/store/07yn015v1h212ld1jnz7qj89sbr373qj-vm-test-run-installer-luksroot-format1.drv
/nix/store/qgr2jqivy137zcz7ijq3ynqrlkgl9xb3-vm-test-run-installer-lvm.drv
/nix/store/0jwh4mrrv2j4q8rzjg7v9i11dzqlikq9-vm-test-run-installer-separateBootFat.drv
/nix/store/fwgnadawrjlby2cwvgly5qx7dq4g9dzj-vm-test-run-installer-separateBoot.drv
/nix/store/g0fmzvzy9bzrzfrnb9kfisb6yl03j6cg-vm-test-run-installer-simpleLabels.drv
/nix/store/5b27cnsj3dkm0mpy0ggdk0g1cs3rv4cy-vm-test-run-installer-simpleProvided.drv
/nix/store/3vrwj6ymchddfcmdp7fm6i0sns3b5h0f-vm-test-run-installer-simpleUefiSystemdBoot.drv
/nix/store/r0ijm30a5whcf2sch88ap02z10gxfbsx-vm-test-run-installer-simple.drv
/nix/store/2165a6fpg7iqcqvijxrs18i1bcy3mgc0-vm-test-run-installer-swraid.drv
/nix/store/81ggv503f3wbak1d99kb2vwgln25l32w-vm-test-run-ipv6.drv
/nix/store/mp7wc4hm5w0icd39lghiwk2sqfdylg1r-vm-test-run-keymap-azerty.drv
/nix/store/c65arh6wgmxmmg97dip9ix2f048ky5m0-vm-test-run-keymap-colemak.drv
/nix/store/17imymhh4klp7ya0sl4rr72msylqg8lp-vm-test-run-keymap-dvorak-programmer.drv
/nix/store/1x1dz39r59fknf4l2fissffh190f7vwp-vm-test-run-keymap-dvorak.drv
/nix/store/w73w9nm5dc4ra6m446jq44ksv5xj3nhw-vm-test-run-keymap-neo.drv
/nix/store/glyb07zzdj85vd7aj6l1inpgb2sv12y8-vm-test-run-keymap-qwertz.drv
/nix/store/xi1afjffml2khpsa43n6x84dyvbxag25-vm-test-run-login.drv
/nix/store/8vka0whs0s1xcy0h5iakrjwqrp5rs4vf-vm-test-run-lightdm.drv
/nix/store/w97xg0safc0kf3kvfcknjpsmpzdh26q1-vm-test-run-login.drv
/nix/store/4dzwmyrqkq9wrqm75qwi0k7ryl009n7q-vm-test-run-misc.drv
/nix/store/jnfrqlzccnvpav3nnv79zrprrbhw22s3-vm-test-run-mutable-users.drv
/nix/store/dgkzfjmipdjsbzsqpk63myqrgq03hvv8-vm-test-run-natWithFirewall.drv
/nix/store/j4nhqd8hx70wvlcsylxgf0szf3rg93w3-vm-test-run-natStandalone.drv
/nix/store/jmp88qpm14ilmmi98jjjr3iyv9gv3bn7-vm-test-run-Bond-Networking-Networkd.drv
/nix/store/sil3wfnxzwc3p2vxqdybpjxh92p0hpjq-vm-test-run-Bridge-Networking-Networkd.drv
/nix/store/m8yy3pxs37d3ljcw7i9g8v30nxlxxiy1-vm-test-run-OneInterfaceDHCP-Networking-Networkd.drv
/nix/store/g8y15mwjhjpmra4h7x40x2bs6np2gkbi-vm-test-run-SimpleDHCP-Networking-Networkd.drv
/nix/store/v30rvzv8p3j8ss830mwxn0a1f26k8bkg-vm-test-run-Link-Networking-Networkd.drv
/nix/store/gvrryr333161ib2y4vyn40g544af0xm4-vm-test-run-Loopback-Networking-Networkd.drv
/nix/store/im7s864z990q10nck8rj975ymjrsw31g-vm-test-run-Privacy-Networking-Networkd.drv
/nix/store/cah1fk1jp4sxbf1gk8nq62iin168zk5y-vm-test-run-routes-Networking-Networkd.drv
/nix/store/x2slf1c00qn7psvxssz12nydikqhxbzd-vm-test-run-Sit-Networking-Networkd.drv
/nix/store/w5byf4i7cny92n7sg9qk8h4ss37kpjr9-vm-test-run-Static-Networking-Networkd.drv
/nix/store/ymr0wp901m51z81fakhz7v0bcw78zxd6-vm-test-run-Virtual-Networking-Networkd.drv
/nix/store/y20ka06c8y1vywc5633gvhlfv9iizmq4-vm-test-run-vlan-Networking-Networkd.drv
/nix/store/x1xw80j597w7rkpj20qlkr1c3mr6wcq3-vm-test-run-Bond-Networking-Scripted.drv
/nix/store/zp23b4l79vqaxxzvhg9rzgnn9f5kngcl-vm-test-run-Bridge-Networking-Scripted.drv
/nix/store/2qk8zyzcryf7ivlqs1xg48bcdm03aydf-vm-test-run-OneInterfaceDHCP-Networking-Scripted.drv
/nix/store/w3clhqxscxr9rp4s6pqkklygagi15mys-vm-test-run-SimpleDHCP-Networking-Scripted.drv
/nix/store/isda8vkkz12bkiav1m4fl627c6p8flmy-vm-test-run-Link-Networking-Scripted.drv
/nix/store/2ms32ja1wj9jjka2wwf0hlm3ccaqka7i-vm-test-run-Loopback-Networking-Scripted.drv
/nix/store/1rmg12v2nmiyszb97i87dc4zc8nppz8m-vm-test-run-MACVLAN-Networking-Scripted.drv
/nix/store/y3psal4h0q5nl8a9fwyripcbafycms9m-vm-test-run-Privacy-Networking-Scripted.drv
/nix/store/yawsy7xxlrx3y2r5cyhg0d2zxf3cl67n-vm-test-run-routes-Networking-Scripted.drv
/nix/store/fxpv8n9khri9yvmcf03xnyir9x933nkc-vm-test-run-Sit-Networking-Scripted.drv
/nix/store/nsf9j6vrr0l60df5r0prf7ymdv4h891v-vm-test-run-Static-Networking-Scripted.drv
/nix/store/ndk95p60jgczvkznzmwx24mzsx0arcgk-vm-test-run-Virtual-Networking-Scripted.drv
/nix/store/14lc0mwm5ljkq2yaky5k1bacymf88z2h-vm-test-run-vlan-Networking-Scripted.drv
/nix/store/18ghglbmh18l46s7yy7pxmzaydhs2lsc-vm-test-run-nfs.drv
/nix/store/hahd2w7xdb3w5ab8k83rpz2mffcm1g9j-vm-test-run-nfs.drv
/nix/store/s8c5bixrhpx27apns0lr8rvyyalah1pa-vm-test-run-oci-containers-podman.drv
/nix/store/17v5a4zs9v37h90hvicyisdr7gcjpwfj-vm-test-run-openssh.drv
/nix/store/28b958a1j462yn0bq3cxqmqdpqai58w2-vm-test-run-pantheon.drv
/nix/store/0gmhir0nfc4hpfgjf5rqly1ykf4n52rz-vm-test-run-php-8.1.16-fpm-nginx-test.drv
/nix/store/gidd07y4pmn7fpk21d90ww9101zmrd60-vm-test-run-php-8.1.16-httpd-test.drv
/nix/store/21nnm9j06n51jp9pkkv7sg3f1c8rcvbw-vm-test-run-php-8.1.16-httpd-pcre-jit-test.drv
/nix/store/3qn3msr8ryvm6d27k3w3mlpc1cwwpccm-vm-test-run-plasma5.drv
/nix/store/kz82kckq4bx6y5mvhc9cfcs9yzdvabv5-vm-test-run-podman.drv
/nix/store/cs3pikyllx9rb04gfqksp0vdw6jhivib-vm-test-run-predictableInterfaceNames-with-networkd.drv
/nix/store/7qxf80clm5iqqxak72kpzfvk05xnlpgc-vm-test-run-predictableInterfaceNames.drv
/nix/store/gmk36akg09zja4i2ayr0rf56q8706b4h-vm-test-run-unpredictableInterfaceNames-with-networkd.drv
/nix/store/kd248ds6xfn74sfgv74rh940yc8fkaw9-vm-test-run-unpredictableInterfaceNames.drv
/nix/store/rwwmihbx58an8jnk9rf0zrihr3yzz192-vm-test-run-printing.drv
/nix/store/xqp039f0kz4m55mmgz2b471mz4arsm18-vm-test-run-printing.drv
/nix/store/vbfrfkmxz9apgjip4xiya4j8x0m0jnhc-vm-test-run-proxy.drv
/nix/store/1hvjyzx60rhyb6nmq6p6ly55vca2dpna-vm-test-run-sddm.drv
/nix/store/va9kzbsqdmj6n9r4kd952bnac606hkra-vm-test-run-shadow.drv
/nix/store/f4f78qz74qm1hriy7r8m0lwrv0anlh0g-vm-test-run-simple.drv
/nix/store/g6rgg7r5pykv5q2x3y7m3zfg1mv6nw4x-vm-test-run-sway.drv
/nix/store/q48sg40yczx27bg6991hccr3pdi2igp7-vm-test-run-switch-test.drv
/nix/store/yi2jsa0759699lg90z6bs1m93g56ijcx-vm-test-run-systemd-networkd-ipv6-prefix-delegation.drv
/nix/store/y70axab66php3152z8zn0ja911vanfnz-vm-test-run-udisks2.drv
/nix/store/49k2p29g6y15iqxnwlydzqydn5b4mxln-vm-test-run-xfce.drv
/nix/store/2pl23xa459k6wyc0j34jjvbli24l74r1-vm-test-run-installer-zfs-root.drv
/nix/store/zmv8334mw547hwa1n8sm5p2xdci7l1ns-emacs-28.2.drv
/nix/store/3gvfs0hg7xasyjqgcdx7ykb2zviss7j3-openjdk-19.0.2+7.drv
/nix/store/nl86rqd0q5h8akmmwg2slq1l244h8z4b-nixpkgs-tarball-23.05pre56789.gfedcba.drv
</pre>

# Last Call For Objections

If you have any objections to this PR merging, *other than* "finish building the full release jobset", please speak up now.  I believe all issues raised so far have been resolved, but if that's not correct now is the time to say so.
