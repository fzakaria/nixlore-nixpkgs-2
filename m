From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: streamLayeredImage fail with tar creation error in GitHub Action
Date: Mon, 28 Aug 2023 16:22:44 +0000
Message-ID: <251995.c1695980526@nixpkgs.nixlore.dev>
In-Reply-To: <251995@nixpkgs.nixlore.dev>
References: <251995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251995#issuecomment-1695980526
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the same behavior as you are when you test it locally:
```
test-customisation-layer> proot warning: can't sanitize binding "/sys/": No such file or directory
test-customisation-layer> proot warning: can't sanitize binding "/nix/store/471lgiv10xg7sygzz38anlkakbsm4p1s-test-customisation-layer/layer.tar": No such file or directory
test-customisation-layer> tar: ./nix/store/471lgiv10xg7sygzz38anlkakbsm4p1s-test-customisation-layer/layer.tar: archive cannot contain itself; not dumped
test-customisation-layer> tar: ./proc/1/clear_refs: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/1/net/ip6_tables_matches: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/1/net/ip6_tables_names: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/1/net/ip6_tables_targets: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/1/net/ip_tables_matches: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/1/net/ip_tables_names: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/1/net/ip_tables_targets: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/1/task/1/clear_refs: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/1/task/1/net/ip6_tables_matches: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/1/task/1/net/ip6_tables_names: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/1/task/1/net/ip6_tables_targets: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/1/task/1/net/ip_tables_matches: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/1/task/1/net/ip_tables_names: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/1/task/1/net/ip_tables_targets: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/10/clear_refs: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/10/net/ip6_tables_matches: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/10/net/ip6_tables_names: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/10/net/ip6_tables_targets: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/10/net/ip_tables_matches: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/10/net/ip_tables_names: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/10/net/ip_tables_targets: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/10/task/10/clear_refs: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/10/task/10/net/ip6_tables_matches: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/10/task/10/net/ip6_tables_names: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/10/task/10/net/ip6_tables_targets: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/10/task/10/net/ip_tables_matches: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/10/task/10/net/ip_tables_names: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/10/task/10/net/ip_tables_targets: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/11/clear_refs: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/11/net/ip6_tables_matches: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/11/net/ip6_tables_names: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/11/net/ip6_tables_targets: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/11/net/ip_tables_matches: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/11/net/ip_tables_names: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/11/net/ip_tables_targets: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/11/task/11/clear_refs: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/11/task/11/net/ip6_tables_matches: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/11/task/11/net/ip6_tables_names: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/11/task/11/net/ip6_tables_targets: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/11/task/11/net/ip_tables_matches: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/11/task/11/net/ip_tables_names: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/11/task/11/net/ip_tables_targets: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/19/clear_refs: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/19/net/ip6_tables_matches: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/19/net/ip6_tables_names: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/19/net/ip6_tables_targets: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/19/net/ip_tables_matches: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/19/net/ip_tables_names: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/19/net/ip_tables_targets: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/19/task/19/clear_refs: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/19/task/19/net/ip6_tables_matches: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/19/task/19/net/ip6_tables_names: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/19/task/19/net/ip6_tables_targets: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/19/task/19/net/ip_tables_matches: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/19/task/19/net/ip_tables_names: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/19/task/19/net/ip_tables_targets: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/26/clear_refs: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/26/net/ip6_tables_matches: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/26/net/ip6_tables_names: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/26/net/ip6_tables_targets: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/26/net/ip_tables_matches: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/26/net/ip_tables_names: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/26/net/ip_tables_targets: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/26/task/26/clear_refs: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/26/task/26/net/ip6_tables_matches: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/26/task/26/net/ip6_tables_names: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/26/task/26/net/ip6_tables_targets: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/26/task/26/net/ip_tables_matches: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/26/task/26/net/ip_tables_names: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/26/task/26/net/ip_tables_targets: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/29/clear_refs: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/29/net/ip6_tables_matches: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/29/net/ip6_tables_names: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/29/net/ip6_tables_targets: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/29/net/ip_tables_matches: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/29/net/ip_tables_names: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/29/net/ip_tables_targets: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/29/task/29/clear_refs: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/29/task/29/net/ip6_tables_matches: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/29/task/29/net/ip6_tables_names: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/29/task/29/net/ip6_tables_targets: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/29/task/29/net/ip_tables_matches: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/29/task/29/net/ip_tables_names: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/29/task/29/net/ip_tables_targets: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/bus/pci/00/00.0: File shrank by 192 bytes; padding with zeros
test-customisation-layer> tar: ./proc/bus/pci/00/02.0: File shrank by 4032 bytes; padding with zeros
test-customisation-layer> tar: ./proc/bus/pci/00/04.0: File shrank by 192 bytes; padding with zeros
test-customisation-layer> tar: ./proc/bus/pci/00/08.0: File shrank by 192 bytes; padding with zeros
test-customisation-layer> tar: ./proc/bus/pci/00/12.0: File shrank by 192 bytes; padding with zeros
test-customisation-layer> tar: ./proc/bus/pci/00/14.0: File shrank by 192 bytes; padding with zeros
test-customisation-layer> tar: ./proc/bus/pci/00/14.2: File shrank by 192 bytes; padding with zeros
test-customisation-layer> tar: ./proc/bus/pci/00/15.0: File shrank by 192 bytes; padding with zeros
test-customisation-layer> tar: ./proc/bus/pci/00/15.1: File shrank by 192 bytes; padding with zeros
test-customisation-layer> tar: ./proc/bus/pci/00/16.0: File shrank by 192 bytes; padding with zeros
test-customisation-layer> tar: ./proc/bus/pci/00/1c.0: File shrank by 4032 bytes; padding with zeros
test-customisation-layer> tar: ./proc/bus/pci/00/1c.6: File shrank by 4032 bytes; padding with zeros
test-customisation-layer> tar: ./proc/bus/pci/00/1d.0: File shrank by 4032 bytes; padding with zeros
test-customisation-layer> tar: ./proc/bus/pci/00/1d.4: File shrank by 4032 bytes; padding with zeros
test-customisation-layer> tar: ./proc/bus/pci/00/1f.0: File shrank by 192 bytes; padding with zeros
test-customisation-layer> tar: ./proc/bus/pci/00/1f.3: File shrank by 192 bytes; padding with zeros
test-customisation-layer> tar: ./proc/bus/pci/00/1f.4: File shrank by 192 bytes; padding with zeros
test-customisation-layer> tar: ./proc/bus/pci/00/1f.5: File shrank by 192 bytes; padding with zeros
test-customisation-layer> tar: ./proc/bus/pci/01/00.0: File shrank by 4032 bytes; padding with zeros
test-customisation-layer> tar: ./proc/bus/pci/02/00.0: File shrank by 4032 bytes; padding with zeros
test-customisation-layer> tar: ./proc/bus/pci/03/00.0: File shrank by 4032 bytes; padding with zeros
test-customisation-layer> tar: ./proc/bus/pci/04/00.0: File shrank by 4032 bytes; padding with zeros
test-customisation-layer> tar: ./proc/bus/pci/04/01.0: File shrank by 4032 bytes; padding with zeros
test-customisation-layer> tar: ./proc/bus/pci/04/02.0: File shrank by 4032 bytes; padding with zeros
test-customisation-layer> tar: ./proc/bus/pci/04/04.0: File shrank by 4032 bytes; padding with zeros
test-customisation-layer> tar: ./proc/bus/pci/05/00.0: File shrank by 4032 bytes; padding with zeros
test-customisation-layer> tar: ./proc/bus/pci/3b/00.0: File shrank by 4032 bytes; padding with zeros
test-customisation-layer> tar: ./proc/bus/pci/71/00.0: File shrank by 4032 bytes; padding with zeros
test-customisation-layer> tar: ./proc/kcore: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/kmsg: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/kpagecgroup: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/kpagecount: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/kpageflags: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/pagetypeinfo: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/slabinfo: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/sys/kernel/cad_pid: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/sys/kernel/usermodehelper/bset: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/sys/kernel/usermodehelper/inheritable: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/sys/net/ipv4/route/flush: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/sys/net/ipv4/tcp_fastopen_key: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/sys/net/ipv6/conf/all/stable_secret: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/sys/net/ipv6/conf/default/stable_secret: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/sys/net/ipv6/conf/lo/stable_secret: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/sys/vm/compact_memory: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/sys/vm/drop_caches: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/sys/vm/mmap_rnd_bits: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/sys/vm/mmap_rnd_compat_bits: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/sys/vm/stat_refresh: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/sysrq-trigger: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/timer_list: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/tty/driver: Cannot open: Permission denied
test-customisation-layer> tar: ./proc/vmallocinfo: Cannot open: Permission denied
test-customisation-layer> tar: Exiting with failure status due to previous errors
test-conf.json> {
test-conf.json>   "architecture": "amd64",
test-conf.json>   "config": {
test-conf.json>     "cmd": [
test-conf.json>       "/nix/store/9nc8d92m3xsdwnabnkkmx05xzfh38azw-test-script/bin/test-script"
test-conf.json>     ]
test-conf.json>   },
test-conf.json>   "os": "linux",
test-conf.json>   "store_dir": "/nix/store",
test-conf.json>   "from_image": null,
test-conf.json>   "store_layers": [
test-conf.json>     [
test-conf.json>       "/nix/store/p58fbj416fzm72h2h2v87h7a8brl55d5-libunistring-1.1"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/7lihz4s5pg8irvp691x94argri346mls-libidn2-2.3.4"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/ibw4h4lp57820gi5i46iwdnp9i58k8li-xgcc-12.3.0-libgcc"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/9la894yvmmksqlapd4v16wvxpaw3rg70-glibc-2.37-8"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/yyfqqmdx3s7w088dqy0qhyqd0gjcvm2k-gcc-12.3.0-libgcc"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/ci51zm09w9skb92zkc5x9x2vr1pkb0h6-gcc-12.3.0-lib"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/ix8bn3420zkyrkirb1aq0ymisil0m216-attr-2.5.1"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/i039srr9s4li309rclbm3421ifavgl0g-zlib-1.2.13"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/r4vxljid3iq94jp7qvd639sps0fscwy3-bash-5.2-p15"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/l9ygjsiicb4p9isxgjqand0049rsqvhg-acl-2.3.1"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/n31yg2ngxgb1smg553q4kak5ckf9cnb3-ncurses-6.4"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/dyqxh02ccis198w7crrwn519z3fyxcwv-gmp-with-cxx-6.3.0"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/pjk8v6xrvfdv7mb7ahsrip5scgf6jbif-bzip2-1.0.8"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/x25wbsvsbnd3xj52pgysblnqgriqg7hr-xz-5.4.4"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/dn5s2bxwvrwn0pjbq3kyqw4lkfbd4az8-libxcrypt-4.4.36"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/ms04w36fj5v565h4sr1giig9ilkhmx4z-expat-2.5.0"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/v79ibnh201vq49q8qmxfmg7hxjigjgdk-gdbm-1.23"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/86wfcbx4zg1dmgrfs2d54flvsdadgb0p-libffi-3.4.4"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/jpkxmjkvqz5c3zq8rg0rad70iw5nv1yx-mailcap-2.1.53"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/crylm3apa6z1cln27agcc64w7ps9qfy2-openssl-3.0.10"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/8sxqidx9fks956gizdg9w9ndmffddvwh-readline-8.2p1"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/s71iqh14mpkga588y5fvsv13d7qdpz45-sqlite-3.42.0"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/dbr96xib9c1d3yqi5iqccz7a89r3qw18-tzdata-2023c"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/5wspmqhgsfs7dza9gcyrj5yxbyd00q7y-coreutils-9.3"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/pkj7cgmz66assy7l18zc7j992npb41nx-python3-3.10.12"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/grcz57p25iazrizgny4saixb17bn73z3-ed-1.19"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/nzxlaxndhjcxk9xxas0gwiywb74zw7a7-gnu-config-2023-07-31"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/k1129sixmk24qqc30paf9adx895y9mnz-pcre2-10.42"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/5ccllrgswk61a44yl7jcxs20jql1y32b-gnused-4.9"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/ir3achw4jh3qyyac0vkj8jb46l06psqh-bzip2-1.0.8-bin"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/pmkqwxzi27lzdzkh2zpqajks9b3521jz-diffutils-3.10"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/yyrljddc4wqraxs72d8kzcf3filcncky-file-5.45"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/039nii0j16pkzabxi9nm5dkh0z8awaww-findutils-4.9.0"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/scv8hzzf0vpxaqj96qjhzdcf04aygga1-gawk-5.2.2"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/b8xs75vdhamg1ccrw93vmyzpbjklyigi-getopt-1.1.6"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/m88w8in2zf5dwijxypyba02f0ff260rm-gnugrep-3.11"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/k51cq3ap20c69wffjsl8qjs21wy5wlrq-gnumake-4.4.1"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/ygjmhqdm8labz14xxscz003srl1p2c94-gnutar-1.35"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/pm6pfypn61d9n9gy19i01ak8hwc6g688-gzip-1.12"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/bxsly8a56yb8kyrq03s82a3vyc8fqrb3-multiple-outputs.sh"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/l6wb1grmnawfvy6xqp5x29jsq9p5dym8-patch-2.7.6"
test-conf.json>     ],
test-conf.json>     [
test-conf.json>       "/nix/store/9n7n6vy7aqncbsdzr3w6bw3bq1a6xm7k-patch-shebangs.sh",
test-conf.json>       "/nix/store/dhg99sq2invv3scrlv6abxsb5pcz8ip6-patchelf-0.15.0",
test-conf.json>       "/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh",
test-conf.json>       "/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh",
test-conf.json>       "/nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh",
test-conf.json>       "/nix/store/sgdq3c3lp6qabfwnrq26qzvrxx101hgi-strip.sh",
test-conf.json>       "/nix/store/ajsgbynk6gimzc75z59pv1ffl79ggvcn-talloc-2.4.1",
test-conf.json>       "/nix/store/8sc724vl78ig662fzlxzg4i6g6m4pf4q-update-autotools-gnu-config-scripts-hook",
test-conf.json>       "/nix/store/ikzmh72n5f785gkfm02kzg4cl8d7hzmg-xz-5.4.4-bin",
test-conf.json>       "/nix/store/6xg259477c90a229xwmb53pdfkn6ig3g-default-builder.sh",
test-conf.json>       "/nix/store/zwcdd92flninhjspfxp8dwqppp75z0jg-fakeroot-1.29",
test-conf.json>       "/nix/store/s6sywn0xbg3i34g3kjq3x4irgsiqhy7f-lndir-1.0.4",
test-conf.json>       "/nix/store/gc1rvs6a8056hn2hy7zdqm3bq1hpizjy-proot-5.4.0",
test-conf.json>       "/nix/store/80fgzsxy3x8gyv9kmjdhmis26grm2adi-stdenv-linux",
test-conf.json>       "/nix/store/9nc8d92m3xsdwnabnkkmx05xzfh38azw-test-script"
test-conf.json>     ]
test-conf.json>   ],
test-conf.json>   "customisation_layer": "/nix/store/471lgiv10xg7sygzz38anlkakbsm4p1s-test-customisation-layer",
test-conf.json>   "repo_tag": "test:latest",
test-conf.json>   "created": "1970-01-01T00:00:01+00:00"
test-conf.json> }
```
