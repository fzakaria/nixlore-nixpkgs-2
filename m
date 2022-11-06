From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxKernel.kernels.linux_rpi4 fails to build
Date: Sun, 06 Nov 2022 09:21:29 +0000
Message-ID: <199828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199828
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
`nix build .#linuxKernel.kernels.linux_rpi4 --system aarch64-linux`

### Build log

[hydra](https://hydra.nixos.org/build/197343233/log)

### Additional context
diff between success and failure according to hydra
```
git log --oneline   d40fea..9d2888
9d28889ac87 Merge pull request #199189 from r-ryantm/auto-update/uhubctl
2b588da75f4 Merge pull request #199188 from fufexan/electron
03439e3ce35 Merge pull request #198964 from ncfavier/alice
a14e3dfaa5a Merge pull request #199182 from jfroche/fix/missing-module-ref
31b41b4a30d uhubctl: 2.4.0 -> 2.5.0
76476ecfcb8 electron_21: 21.0.1 -> 21.2.1
27eae99b3e4 Merge #198236: staging-next 2022-10-28
ceefe5ed441 Merge #199184: quictls: 3.0.5* -> 3.0.7*
bbae16baa9c quictls: 3.0.5+quick_unstable-2022-07.05 -> 3.0.7+quic1
7506fbd7f43 nixos/cachix-watch-store: fix missing reference to the module
aaef5af8b94 doas: fix no-pam build with libxcrypt
b12db0624fe Merge pull request #199103 from atorres1985-contrib/ventoy
6b10854c819 Merge pull request #194232 from yrd/rnote
3170af7cf7f Merge pull request #199155 from lovesegfault/pahole-1.24
5d9a2f1cdfc ventoy-bin: fix VentoyPlugson
ed01574fba3 Merge pull request #199055 from markuskowa/upd-qradiolink
07c0c2707bf Merge pull request #198054 from michaeladler/obsidian
6d973d73893 Merge pull request #199147 from erikarvstedt/fix-bitcoind-startup
3afaf7d2630 verilator: enable doCheck = true
5ceadb26b84 verilator: 4.226 -> 5.002
69df0f15ccd Revert "Revert "pahole: 1.23 -> 1.24""
c459a3638a5 Merge pull request #198992 from lovesegfault/kernel-drop-eol
f43a8d14d86 Merge pull request #199110 from NickCao/amarok
68fbe0a4cfb Merge pull request #199109 from NickCao/xca
00a94dded0d Merge pull request #199082: gnomeExtensions: auto-update
d666b6c19a4 linuxKernel.kernels.linux_testing_bcachefs: 2022-09-28 -> 2022-10-31
6c871c38be7 xca: build with openssl 3.0
a06429504b6 poppler: 22.09.0 → 22.11.0
30a7d57f6a6 rnote: 0.5.4 -> 0.5.7
969a4732ff0 scribus: fix for Poppler 22.09
085e1f9e3f1 inkscape: fix for Poppler 22.09
fdccee28a73 Merge pull request #198362 from r-ryantm/auto-update/nordzy-icon-theme
4b05cc6f66f Merge master into staging-next
ca9eb8eee37 poppler: 22.08.0 -> 22.09.0
c020d94ff9b rust-analyzer-unwrapped: 2022-10-24 -> 2022-10-31
50e75b75722 Merge pull request #199139 from bobby285271/cinnamon
828cd4c8952 nixos/bitcoind: fix rare startup error
238d1dbf627 Merge pull request #199138 from madjar/remove-maintainer
3c86c4cea7c Merge pull request #190915 from LumiGuide/yorickvp/upstr-wgup
cfdce3b542b cloud-init: remove madjar from maintainers
2c039bba788 rustc: removing madjar as maintainer
2dfcc01899e cinnamon.cinnamon-control-center: Fix some localization issues
a704b902958 Merge pull request #199123 from fabaff/peaqevcore-bump
fcee72f1686 Merge pull request #199124 from fabaff/teslajsonpy-bump
d27e9c850c1 Merge pull request #199126 from fabaff/fastapi-bump
03b9afec39d Merge pull request #198954 from r-ryantm/auto-update/python310Packages.pynndescent
309364c8e03 nordzy-icon-theme: 1.7.3 -> 1.7.6
1268429f00c Merge pull request #198796 from squalus/librewolf
70ca403dc22 openssl(_3): enable KTLS only on Linux
a4f6258b195 python310Packages.fastapi: 0.85.1 -> 0.85.2
428f22c3596 gopls: 0.10.0 -> 0.10.1 (#199050)
56cd38ade33 python310Packages.teslajsonpy: 3.0.0 -> 3.1.0
5f428e4188f python310Packages.peaqevcore: 7.0.13 -> 7.1.9
d507aebe96c Merge pull request #199116 from fabaff/hypothesis-auto-fix
79e682ad1b0 Merge pull request #198792 from erikarvstedt/extra-container-0.11
9498bece049 Merge pull request #199096 from NickCao/cryptg
9cac1e13840 Merge pull request #198863 from Enzime/fix-synergy-m1-mac
53c55a9ff49 python310Packages.hypothesis-auto: fix validation issue
500bb8fe97c Merge pull request #199087 from tjni/sourcehut-update
f61da926f59 Merge pull request #199022 from cpcloud/fix-dask-gateway
b0664a021ed python310Packages.cryptg: disable on older Python releases
f8dbeedada7 Merge pull request #199108 from r-ryantm/auto-update/sqlfluff
9daf2666f03 Merge pull request #199095 from r-ryantm/auto-update/python310Packages.yappi
3132bf5aa9c Merge pull request #199067 from r-ryantm/auto-update/python310Packages.sqlmap
bc66774b7d9 Merge pull request #199064 from fabaff/angr-bump
abacd627e9a Merge pull request #199061 from fabaff/flipr-api-bump
a87f7b698b2 obsidian: 1.0.0 -> 1.0.3
870d6363f52 Merge pull request #199058 from fabaff/pip-audit-bump
97eb75c57fa Merge pull request #199080 from r-ryantm/auto-update/python310Packages.transformers
951f81c0cc3 nixos/systemd-unit-options: document correct wantedBy default for user units (#199007)
17847f29406 Merge pull request #199090 from figsoda/ruff
8ec8ede2912 Merge pull request #199088 from figsoda/cargo-audit
b2ef03ebe9e Merge pull request #199089 from figsoda/cargo-zigbuild
ee8f584c198 Merge pull request #197539 from wegank/gmic-aarch64-darwin
7860dac11ab Merge pull request #199019 from r-ryantm/auto-update/dendrite
d6b87890057 Merge master into staging-next
a23b67add1b amarok: build with openssl 3.0
23c102afc21 Merge pull request #198676 from cofob/cofob-proxmox-backup
ac8aebad005 sqlfluff: 1.4.0 -> 1.4.1
36ed4b09171 terraform-providers.lxd: 1.7.2 -> 1.7.3
df77598045f terraform-providers.baiducloud: 1.16.2 -> 1.16.3
b3bacada0a8 terraform-providers.ksyun: 1.3.55 → 1.3.56
e9c3f01cd45 terraform-providers.cloudflare: 3.26.0 → 3.27.0
5872c135659 python3Packages.cryptg: 0.3.1 -> 0.4
7c665a85b9b python310Packages.yappi: 1.3.6 -> 1.4.0
067c3ad6a79 Merge pull request #198953 from SuperSandro2000/yq-go
9a45d921bef ruff: 0.0.93 -> 0.0.94
d28249cfd26 rapidfuzz-cpp: fix build on aarch64-darwin
0fcbe58a19e cargo-zigbuild: 0.14.0 -> 0.14.1
d38afed36a9 agola: init at 0.7.0
f59df4069f1 cargo-audit: 0.17.2 -> 0.17.3
d17013ea9e2 blightmud: 4.0.0 -> 5.0.0
fdd9ddb34ca jruby: 9.3.8.0 -> 9.3.9.0
4e789b928bf netbird: 0.10.2 -> 0.10.3
b0ae739c9d9 sourcehut.buildsrht: 0.82.8 -> 0.83.0
608eb68fd8a sourcehut.hubsrht: fix missing pyyaml dependency
e1930cf933f nixos/sourcehut: removing myself from maintainers
511be9e2258 sourcehut: fix pagessrht
875723f3c13 sourcehut: clean formatting
664edda544f sourcehut: fix #198478
8988d3e8615 gnomeExtensions: auto-update
6cd880e0e57 Merge pull request #199071 from marsam/update-nodejs-14_x
f575bea5d61 Merge pull request #198906 from fabaff/authlib
744758b2aa8 python310Packages.transformers: 4.23.1 -> 4.24.0
d3e16830b27 apfel: fix build on aarch64-darwin
d96a2451b3d Merge pull request #196163 from lucperkins/temporalite
70e76503862 Merge pull request #199059 from fabaff/twilio-bump
f1ed4dccd53 Merge pull request #199060 from fabaff/parsel-bump
03f4da9eb34 Merge pull request #186603 from ncfavier/discord-nss
858976740b4 Merge pull request #199047 from r-ryantm/auto-update/httm
075f0857ddf Merge master into staging-next
5571bd18dc0 Merge pull request #199049 from marsam/update-millet
b9c15427991 Merge pull request #199028 from siraben/pwntools-darwin
e88df671f29 python310Packages.authlib: 1.0.1 -> 1.1.0
b89bcd15f9a python310Packages.pynndescent: add input
95cb71b71b8 Merge pull request #199031 from r-ryantm/auto-update/python310Packages.qcelemental
0a6de57027e Merge pull request #199051 from r-ryantm/auto-update/gmid
2051dbf99a0 Merge pull request #199041 from r-ryantm/auto-update/python3.10-siobrultech-protocols
34685273731 python310Packages.sqlmap: 1.6.10 -> 1.6.11
a809c6dd4a2 Merge pull request #198709 from fabaff/mezzanine-fix
1916141780b Merge pull request #198848 from fabaff/blis-fix
8326a502725 Merge pull request #198948 from fabaff/pytest-doctestplus-bump
13fdc761fb2 python310Packages.flipr-api: 1.4.2 -> 1.4.3
aee30a88015 python310Packages.parsel: 1.6.0 -> 1.7.0
814628a45da Merge pull request #174951 from dpausp/fix-pam-tty-audit
667df782dff python310Packages.twilio: 7.15.0 -> 7.15.1
a01b2b807e7 Merge pull request #197221 from azahi/endlessh-module
d68593bef66 python310Packages.angr: 9.2.24 -> 9.2.25
e54ae8cae8d python310Packages.cle: 9.2.24 -> 9.2.25
0f48cfa9081 python310Packages.claripy: 9.2.24 -> 9.2.25
39882815a9d python310Packages.pyvex: 9.2.24 -> 9.2.25
8f9de886521 python310Packages.ailment: 9.2.24 -> 9.2.25
cf2685d09c2 python310Packages.archinfo: 9.2.24 -> 9.2.25
ce4f1ac8b8f pip-audit: 2.4.4 -> 2.4.5
796cc1ad514 Merge pull request #198532 from raindev/syncthing-devices-folders
48ad0adc7e5 qradiolink: 0.8.6-2 -> 0.8.7-1
741b917812a Merge pull request #198658 from eyJhb/nsz
b9f986fb417 Merge pull request #199004 from SuperSandro2000/vmware-guest-xserver
42e98b33433 Merge pull request #195752 from sheldonneuberger-sc/snn-android-ndk
62bf5bbe29a go_1_19: 1.19.2 -> 1.19.3
666e33e99ce go_1_18: 1.18.7 -> 1.18.8
dcb0e1f6923 Merge pull request #194059 from onny/invoiceplane-test
db08a1dfae1 gmid: 1.8.4 -> 1.8.5
0be64cb3231 feishu: fix autopatchelf missing libgcrypt
115f084d45b argparse: fix build
9b93a812d12 Merge pull request #198893 from fabaff/memray-bump
ddb1679362f Merge pull request #199043 from qowoz/fd
7902df29a8f iperf: 3.11 -> 3.12
495423345a7 Merge pull request #198982 from SuperSandro2000/python310Packages.duo-client
49558d60721 Merge pull request #198974 from SuperSandro2000/python310Packages.hstspreload
4a8e1deb6aa Merge pull request #199023 from r-ryantm/auto-update/python310Packages.python-box
aced801eed2 Merge pull request #199036 from r-ryantm/auto-update/python310Packages.regenmaschine
4f4a63cbf8b python310Packages.asdf: allow later jsonschema releases
78095a966ee Merge pull request #192414 from loicreynier/feat-nodepackages-coc-ltex-init
59feb42a52c Merge pull request #199042 from SuperSandro2000/vim-tridactyl
8e7b785d5ef httm: 0.15.8 -> 0.16.5
50fa198362c hydra_unstable: 2022-09-08 -> 2022-10-22
8f6a2a16b0d nsz: init at 4.1.0
6b654312794 Merge pull request #199038 from r-ryantm/auto-update/flyctl
58814767266 Merge pull request #199018 from marsam/update-nvcheker
fbc52015b67 vimPlugins: add tridactyl/vim-tridactyl
527fd33cc9a vimPlugins: update
8e9ec87563e fd: 8.4.0 -> 8.5.0
6b6c55425bd python310Packages.siobrultech-protocols: 0.6.0 -> 0.7.0
0377bdcfb4c Merge pull request #199026 from n0emis/flexoptix-5.13.0
009822ffe81 flyctl: 0.0.425 -> 0.0.426
99401a0e30d python310Packages.regenmaschine: 2022.10.0 -> 2022.10.1
372f7f4edd3 python310Packages.qcelemental: 0.25.0 -> 0.25.1
4fe3556c48f python310Packages.ansible-compat: remove myself from maintainers
a5a7a417e69 python3Packages.pwntools: don't wrap gdb on darwin
dc595f1a6bb python3Packages.rpyc: disable checks on darwin
22ff65437b4 Merge pull request #199021 from marsam/update-actionlint
56a67e54624 Merge pull request #198880 from r-ryantm/auto-update/sentry-cli
a6e8bd09f38 invoiceplane: 1.5.11 -> 1.6-beta-1
409cff67c35 flexoptix-app: 5.12.2 -> 5.13.0
1d17382a79a Merge pull request #198955 from r-ryantm/auto-update/autotiling
f80ace666a3 Merge pull request #198245 from jojosch/factorio-update
46ad5689b22 Merge pull request #198905 from jojosch/jellyfin-update
98c61465b14 Merge pull request #198927 from aaronjheng/stunnel
fcdd98109fc Merge pull request #198945 from r-ryantm/auto-update/ansible-lint
232cf3b0386 Merge pull request #198959 from afh/afh-musikcube-update
6aafc91c8d9 Merge pull request #198996 from figsoda/update-cargo-deny
37dc9497d7c python310Packages.python-box: 6.0.2 -> 6.1.0
b4f201f0d4c python3Packages.dask-gateway: add setuptools as native build input
b5113363f48 dendrite: 0.10.4 -> 0.10.5
81a7da0a929 Merge pull request #198877 from r-ryantm/auto-update/resvg
1cff2319c18 Merge pull request #199013 from r-ryantm/auto-update/cloud-nuke
ef41cdba6c2 Merge master into staging-next
04f7dcbc66f Merge pull request #198994 from kilianar/papirus-icon-theme-20221101
1acb376ad52 Merge pull request #198870 from wegank/asl-aarch64-darwin
c5f073cb0c4 Merge pull request #198797 from SuperSamus/mgba-desktop
7f372dbb8f0 cloud-nuke: 0.20.0 -> 0.21.0
2e92b7cf573 Merge pull request #188626 from rapenne-s/include_patches_tarballs
597ed547fc4 Merge pull request #198637 from prusnak/miniupnpc
da976540fb8 Merge pull request #199003 from fabaff/meshtastic-bump
19104acf525 Merge pull request #199002 from prusnak/lnd
f7ef72305d7 librewolf: 106.0.1-1 -> 106.0.3-1
c79ecc1b3af sbt: 1.7.2 -> 1.7.3 (#198879)
4ca8261132e nixos/vmware-guest: depend headless option on xserver availability
fc13f439c33 python310Packages.meshtastic: 1.3.44 -> 2.0.1
d7788c73037 miniupnpc_1: drop
991a5ca464e lnd: 0.15.2-beta -> 0.15.4-beta
da20b0814d0 python310Packages.cma: limit tests
4f2d34ad528 python310Packages.pymc: 4.1.3 -> 4.3.0
4689b87f78b python310Packages.arviz: 0.12.1 -> 0.13.0
eeca5969b3f openssl: 3.0.5 -> 3.0.7
004193023e1 Merge pull request #198766 from fabaff/legitify
d14595d3282 Merge pull request #198779 from fabaff/bomber
bf58b9f24e1 Merge pull request #198896 from fabaff/libreddit-bump
a7fbe87b2e1 Merge pull request #198899 from fabaff/readme-renderer-bump
46e98ee19d0 Merge pull request #198900 from fabaff/types-pytz-bump
dd4481ec9fa cargo-deny: 0.13.1 -> 0.13.2
31854fc9540 temporalite: fix merge conflict
ee2353c8bf3 papirus-icon-theme: 20220910 -> 20221101
8cc5d8e32a6 linuxKernel.kernels.linux_5_19: drop
d242221640a temporalite: init at 0.2.0
c3033dafb0e Merge pull request #198783 from aacebedo/linux-testing_6.1_rc3
6739decba35 cppcheck: fix broken hash
481fe3f8e71 python310Packages.duo-client: 4.4.0 -> 4.5.0
ed58834ee08 Merge pull request #198956 from BillHuang2001/update/gym
e5ff8113fbb python310Packages.hstspreload: 2022.10.1 -> 2022.11.1
cce5b627399 linuxKernel.kernels.linux_testing: 6.0-rc5 -> 6.1-rc3
b4a893c23d4 alice: init at 2.003
06c9d4d95c1 gym: 0.21.0 -> 0.26.2
8a837a95ed5 crimson-pro: init at unstable-2022-08-30
9f252b319eb musikcube: 0.98.0 -> 0.98.1
6bcc117fcfb Merge pull request #198929 from r-ryantm/auto-update/yq-go
739857a03ee autotiling: 1.7 -> 1.8
cd0a368e083 yutto: move to all-packages and 2.0.0b15 -> 2.0.0b16
c826d7826d3 python310Packages.pynndescent: 0.5.7 -> 0.5.8
2088dd42690 Merge #198892: texlive.combined.scheme-minimal: fix build
87598a6ded1 texlive.combined.scheme-minimal: fix build
d8d07760bc9 Merge pull request #197043 from r-ryantm/auto-update/dolibarr
51047b2a8df Merge pull request #198926 from Scrumplex/update-prismlauncher-5.1
13743c8bcda Merge pull request #198924 from SuperSandro2000/gopls
7d34cafe4a5 Merge pull request #198942 from r-ryantm/auto-update/act
3f4650ef903 yq-go: 4.29.1 -> 4.29.2
277bd868d96 python310Packages.pytest-doctestplus: 0.11.2 -> 0.12.1
45246916946 Merge pull request #196811 from fabaff/demetriek
48bb283712a ansible-lint: 6.8.2 -> 6.8.5
2e926d5e030 Merge pull request #198907 from fabaff/casbin-bump
d3ac9817b3a act: 0.2.32 -> 0.2.33
48adf8f8d12 nixos/tests/dolibarr: add to all-tests
81edd61a2e7 Merge pull request #198909 from gador/credslayer-broken
ff6944b4353 Merge pull request #198918 from kilianar/fava-1.23.1
34e17488ab3 unciv: 4.2.13 -> 4.2.16
86e9b3ef8a5 python310Packages.spyder: update inputs
d34a0432ac2 python310Packages.pylsp-mypy: add missing input
0e8841121fd Merge pull request #197439 from schnusch/oath-toolkit
7da36604488 Merge pull request #198916 from r-ryantm/auto-update/vengi-tools
1930722bb63 Merge pull request #197495 from NickCao/apfs
0ada81696d9 Merge master into staging-next
8fc819a6017 Merge pull request #198818 from fortuneteller2k/xanmod
e0cec52d57d haskell.packages.ghcjs.stm: 2.5.0.2 -> stm 2.5.1.0
9a33ad65cd2 Merge pull request #198666 from vifino/linux-no_hz
9560b116e45 Merge pull request #198338 from anthonyroussel/commitizen_2_37
358b35c8d0d Merge pull request #197953 from OPNA2608/update/libvgm
3357d39dc0c plantuml: 1.2022.10 -> 1.2022.12
bf8b7091ec0 Merge pull request #198914 from yorickvP/drop-mariadb107
768f41a1e4b Merge pull request #196345 from aaronjheng/lnch
b10ae8bdc1e Merge pull request #196026 from christophcharles/nqc
2f397f1cca6 Merge pull request #198821 from r-ryantm/auto-update/grcov
10fa88a7105 yq-go: 4.29.1 -> 4.29.2
adf91a16c03 Merge pull request #198897 from r-ryantm/auto-update/python310Packages.miniaudio
3eefd83c5fd Merge pull request #198068 from linsui/jami
5dfcc4f9ab8 Merge pull request #198890 from r-ryantm/auto-update/tar2ext4
c893d79aa27 Merge pull request #198912 from r-ryantm/auto-update/trivy
c92bfb0b013 home-assistant: update component-packages
d6a2e039bb3 python310Packages.demetriek: init at 0.4.0
ede624253ed stunnel: 5.65 -> 5.66
20c2edde84f libreddit: update repository location
c77f59d15b2 prismlauncher: 5.0 -> 5.1
76debf622dc Merge pull request #198762 from uvNikita/webex/update
e10a9e858ba Merge pull request #198831 from r-ryantm/auto-update/python310Packages.ansible-compat
9ed8ce7ff37 Merge pull request #198609 from natsukium/mmseqs2/init
8ff7e7e6440 gopls: 0.9.5 -> 0.10.0
57b57170f49 synergy: fix build on aarch64-darwin
ddcd07f4a8a pianobooster: 0.7.2b -> 1.0.0 (#197900)
79af9f0ac20 python310Packages.python-lsp-server: adjust postPatch
06c9d4d95c1 gym: 0.21.0 -> 0.26.2
8a837a95ed5 crimson-pro: init at unstable-2022-08-30
9f252b319eb musikcube: 0.98.0 -> 0.98.1
6bcc117fcfb Merge pull request #198929 from r-ryantm/auto-update/yq-go
739857a03ee autotiling: 1.7 -> 1.8
cd0a368e083 yutto: move to all-packages and 2.0.0b15 -> 2.0.0b16
c826d7826d3 python310Packages.pynndescent: 0.5.7 -> 0.5.8
2088dd42690 Merge #198892: texlive.combined.scheme-minimal: fix build
87598a6ded1 texlive.combined.scheme-minimal: fix build
d8d07760bc9 Merge pull request #197043 from r-ryantm/auto-update/dolibarr
51047b2a8df Merge pull request #198926 from Scrumplex/update-prismlauncher-5.1
13743c8bcda Merge pull request #198924 from SuperSandro2000/gopls
7d34cafe4a5 Merge pull request #198942 from r-ryantm/auto-update/act
3f4650ef903 yq-go: 4.29.1 -> 4.29.2
277bd868d96 python310Packages.pytest-doctestplus: 0.11.2 -> 0.12.1
45246916946 Merge pull request #196811 from fabaff/demetriek
48bb283712a ansible-lint: 6.8.2 -> 6.8.5
2e926d5e030 Merge pull request #198907 from fabaff/casbin-bump
d3ac9817b3a act: 0.2.32 -> 0.2.33
48adf8f8d12 nixos/tests/dolibarr: add to all-tests
81edd61a2e7 Merge pull request #198909 from gador/credslayer-broken
ff6944b4353 Merge pull request #198918 from kilianar/fava-1.23.1
34e17488ab3 unciv: 4.2.13 -> 4.2.16
86e9b3ef8a5 python310Packages.spyder: update inputs
d34a0432ac2 python310Packages.pylsp-mypy: add missing input
0e8841121fd Merge pull request #197439 from schnusch/oath-toolkit
7da36604488 Merge pull request #198916 from r-ryantm/auto-update/vengi-tools
1930722bb63 Merge pull request #197495 from NickCao/apfs
0ada81696d9 Merge master into staging-next
8fc819a6017 Merge pull request #198818 from fortuneteller2k/xanmod
e0cec52d57d haskell.packages.ghcjs.stm: 2.5.0.2 -> stm 2.5.1.0
9a33ad65cd2 Merge pull request #198666 from vifino/linux-no_hz
9560b116e45 Merge pull request #198338 from anthonyroussel/commitizen_2_37
358b35c8d0d Merge pull request #197953 from OPNA2608/update/libvgm
3357d39dc0c plantuml: 1.2022.10 -> 1.2022.12
bf8b7091ec0 Merge pull request #198914 from yorickvP/drop-mariadb107
768f41a1e4b Merge pull request #196345 from aaronjheng/lnch
b10ae8bdc1e Merge pull request #196026 from christophcharles/nqc
2f397f1cca6 Merge pull request #198821 from r-ryantm/auto-update/grcov
10fa88a7105 yq-go: 4.29.1 -> 4.29.2
adf91a16c03 Merge pull request #198897 from r-ryantm/auto-update/python310Packages.miniaudio
3eefd83c5fd Merge pull request #198068 from linsui/jami
5dfcc4f9ab8 Merge pull request #198890 from r-ryantm/auto-update/tar2ext4
c893d79aa27 Merge pull request #198912 from r-ryantm/auto-update/trivy
c92bfb0b013 home-assistant: update component-packages
d6a2e039bb3 python310Packages.demetriek: init at 0.4.0
ede624253ed stunnel: 5.65 -> 5.66
20c2edde84f libreddit: update repository location
c77f59d15b2 prismlauncher: 5.0 -> 5.1
76debf622dc Merge pull request #198762 from uvNikita/webex/update
e10a9e858ba Merge pull request #198831 from r-ryantm/auto-update/python310Packages.ansible-compat
9ed8ce7ff37 Merge pull request #198609 from natsukium/mmseqs2/init
8ff7e7e6440 gopls: 0.9.5 -> 0.10.0
57b57170f49 synergy: fix build on aarch64-darwin
ddcd07f4a8a pianobooster: 0.7.2b -> 1.0.0 (#197900)
79af9f0ac20 python310Packages.python-lsp-server: adjust postPatch
ba15914be7a v4l2loopback: unstable-2021-07-13 -> unstable-2022-08-05
1dfb8fb7a9c python310Packages.python-lsp-server: switch to optional-dependencies
c97de213e21 Merge pull request #198852 from wegank/lpcnetfreedv-0.2
83d02e230fb linux_xanmod_stable: point to latest
79af3041e6e python310Packages.aeppl: 0.0.35 -> 0.0.38
172ec47d51a fava: 1.23 -> 1.23.1
f627f3a2b51 skypeforlinux: remove nix store path references in desktop files
7408ad5e143 Merge pull request #198615 from r-ryantm/auto-update/victoriametrics
9ae430af84a vengi-tools: 0.0.21 -> 0.0.22
a089f798235 mariadb_107: drop ahead of 22.11 release
9346d33f4da Merge pull request #198488 from LeSuisse/mysql57-remove-derivation-files
ab8f86d73f9 various: add bobby285271 as maintainer (#198911)
a37dd75ba46 Merge pull request #198901 from r-ryantm/auto-update/python310Packages.moku
8b054c62e73 trivy: 0.33.0 -> 0.34.0
86905139ba6 python310Packages.aesara: 2.8.1 -> 2.8.4
4655c35887c (gador/credslayer-broken, credslayer-broken) credslayer: mark as broken
ef2f213d965 tbls: 1.56.5 -> 1.56.6
be609d541a9 Merge pull request #198757 from zuzuleinen/update-bob
6110cca56f5 python310Packages.casbin: 1.17.2 -> 1.17.3
b01cc6f8b02 Merge pull request #198895 from r-ryantm/auto-update/sundials
37c2766e1ef konf: 0.4.0 -> 0.5.1
73f8432f144 jellyfin: 10.8.6 -> 10.8.7
c9a4c000218 python310Packages.moku: 2.4 -> 2.5.1
1ce7100c4f5 python310Packages.readme_renderer: 37.2 -> 37.3
5bd89ea48b9 python310Packages.types-pytz: 2022.5.0.0 -> 2022.6.0.1
c0f65ad0211 jellyfin-web: 10.8.6 -> 10.8.7
5eee2c72a01 python310Packages.miniaudio: 1.52 -> 1.53
84ffd005957 libreddit: 0.22.9 -> 0.23.1
9374e695b9b memray: 1.3.1 -> 1.4.0
833ff6b83cc Merge pull request #198881 from r-ryantm/auto-update/python310Packages.jupyterlab_server
8f00715ad0d tar2ext4: 0.9.4 -> 0.9.5
2374834877a Merge pull request #198828 from r-ryantm/auto-update/irssi
6cefe412692 Merge pull request #198840 from fabaff/python-bsblan-bump
985922a0dd4 Merge pull request #198882 from r-ryantm/auto-update/python310Packages.libpyfoscam
3d65a6ba78e Merge pull request #198873 from r-ryantm/auto-update/python310Packages.emoji
8087151f443 Merge pull request #198875 from r-ryantm/auto-update/python310Packages.findpython
cef04716236 sundials: 6.4.0 -> 6.4.1
ce3a4902bfd Merge pull request #198858 from fabaff/tank-utility-fix
91b8f8d639a Merge pull request #198811 from NixOS/psalm
d43d935b030 Merge pull request #198834 from shyim/update-box
e29f5841abe Merge pull request #198856 from r-ryantm/auto-update/nix-eval-jobs
46f39aef702 python310Packages.libpyfoscam: 1.2.1 -> 1.2.2
59dbe99544e python310Packages.jupyterlab_server: 2.16.1 -> 2.16.2
a7fa9e4e76b Merge master into staging-next
4a9c748be14 sentry-cli: 2.8.0 -> 2.8.1
0b7786987ae linux_xanmod: add additional kconfig options
63de74a3a77 resvg: 0.24.0 -> 0.25.0
afcb9e9c281 terraform-providers.tls: 4.0.3 → 4.0.4
e35ec99b093 terraform-providers.spotinst: 1.85.1 → 1.86.0
455b4189559 terraform-providers.snowflake: 0.46.0 → 0.49.0
9ff0584b8a3 terraform-providers.sentry: 0.9.4 → 0.10.0
db577ad656e terraform-providers.kubernetes: 2.14.0 → 2.15.0
abe0a446bc8 terraform-providers.google-beta: 4.41.0 → 4.42.0
d5222703638 terraform-providers.huaweicloud: 1.41.1 → 1.42.0
6391ad91398 terraform-providers.http: 3.1.0 → 3.2.0
83cd1320ccf terraform-providers.alicloud: 1.189.0 → 1.190.0
cf6d6649004 terraform-providers.google: 4.41.0 → 4.42.0
e94a8ee1d35 nodejs-14_x: 14.20.1 -> 14.21.0
4c573c25b66 millet: 0.5.10 -> 0.5.12
56d983fcae0 python310Packages.nvchecker: 2.9 -> 2.10
456f816efcb actionlint: 1.6.21 -> 1.6.22
940a3b6ea68 python310Packages.findpython: 0.2.1 -> 0.2.2
8960d62f97d python310Packages.emoji: 2.1.0 -> 2.2.0
049d684ffc8 asl: fix build on aarch64-darwin
60426c0a356 Merge pull request #198758 from zendo/update-metadata-cleaner
4acd423637f k3sup: 0.12.7 -> 0.12.10
ef3f5f402cd prometheus-redis-exporter: 1.44.0 -> 1.45.0
30507f88ad9 freedv: 1.8.3.1 -> 1.8.4
3f25fcd6602 codec2: add freedv support
4fe2fe1a512 lpcnetfreedv: unstable-2021-06-29 -> unstable-2022-08-22
6b099837850 python310Packages.tank-utility: bypass detection of urllib3[secure]
facfd565093 Merge master into staging-next
f7ecc5425cf Merge pull request #186833 from r-ryantm/auto-update/python310Packages.murmurhash
01d8e021756 nix-eval-jobs: 2.9.0 -> 2.11.0
3ba872b85fd python310Packages.spacy-transformers: update postPatch
2855d863456 motion: 4.4.0 -> 4.5.0
a4960686f54 python310Packages.spacy: update postPatch
f2846c7580a Merge pull request #198754 from drupol/hedgedoc/bump-to-1.9.5
9150e891f6f python310Packages.thinc: add confection
ce794c0eafd Merge pull request #198832 from fabaff/griffe-bump
0350dfba7ae python310Packages.blis: allow later numpy releases
4d093210540 Merge pull request #198850 from fabaff/confection
03c1c2715fe Merge pull request #184176 from r-ryantm/auto-update/python3.10-wasabi
e811f473986 python310Packages.murmurhash: add pythonImportsCheck
7952846effb Merge pull request #196353 from r-ryantm/auto-update/python310Packages.preshed
f8b658aab63 Merge pull request #198846 from r-ryantm/auto-update/python3.10-pyiqvia
9dfd4741c4b python310Packages.confection: init at 0.0.3
2216d5beaea stylua: 0.15.1 -> 0.15.2
21e32944b5e taplo: 0.7.2 -> 0.8.0
b6e25014b19 Merge pull request #198743 from figsoda/update-pods
28f46060dcc Merge pull request #198694 from figsoda/update-star-history
f51e59f2341 commitizen: add passthru.updateScript
d7266ab6d67 commitizen: 2.35.0 -> 2.37.0
aa7afd8d40d doctl: fix cross compilation
4f3bc69ff87 Merge pull request #198843 from fabaff/pyipp-bump
dd2fe43109a python310Packages.pyiqvia: 2022.04.0 -> 2022.10.0
0430a1ee5c9 Merge pull request #198790 from fabaff/neo4j-bump
c8b301b7970 Merge pull request #198799 from r-ryantm/auto-update/python3.10-srp
d8be1b011fa libphonenumber: fix cross-compilation
4b7ecfa185a python310Packages.pyipp: 0.12.0 -> 0.12.1
d8218497d31 Merge pull request #198822 from fabaff/pyopenuv-bump
d9ca370401d python310Packages.python-bsblan: 0.5.6 -> 0.5.7
44171d0258f Merge pull request #198806 from fabaff/pywizlight-input
b37df78bfe9 doc/languages-frameworks/rust: example for disabling tests (#198705)
78723ab9c32 Merge pull request #197410 from wesleyjrz/fix/sumneko-lua-language-server
44a6dcf8343 Merge pull request #192266 from max-privatevoid/pr-matrix-appservice-discord-closure-bloat
7c6dccff1a3 Merge pull request #197519 from r-ryantm/auto-update/darkman
b7402398c56 Merge pull request #197606 from wegank/xorg-server-darwin
aaa66818c7f Merge pull request #197956 from r-ryantm/auto-update/AusweisApp2
4b1bf221b7c Merge pull request #197216 from r-ryantm/auto-update/dgraph
648ba09a49b Merge pull request #193050 from linsui/espeak
21fdd3855b7 Merge pull request #198590 from zhaofengli/cemu-wiiu
34be1054a7c Merge pull request #198630 from r-ryantm/auto-update/arkade
76438a8dbfb Merge pull request #198041 from amesgen/seaborn-0.12.1
cd7e12add58 Merge pull request #198812 from r-ryantm/auto-update/oh-my-zsh
46818e4153a Merge pull request #198794 from anthonyroussel/rsyslog_8.2210.0
362681d8b92 Merge pull request #198772 from fabaff/hyfetch-bump
d3efb41cd4b Merge pull request #198816 from romildo/upd.jgmenu
4f578293039 rl-2211: Mention the cemu-ti rename
ced4404934f cemu: init at 2.0-10
9ae40c06b0c maintainers: add baduhai
73410c10432 zarchive: init at 0.1.2
5fb8428618d cubeb: init at unstable-2022-10-18
75bb9aeda42 phpPackages.box: 3.16.0 -> 4.1.0
7c0572c1acb Merge pull request #198786 from figsoda/update-ruff
a4ef10a8600 Merge pull request #198788 from r-ryantm/auto-update/sqlfluff
f37e3023a56 Merge pull request #198824 from r-ryantm/auto-update/python310Packages.aioesphomeapi
1508c10345c python310Packages.griffe: 0.22.2 -> 0.23.0
3e23abf416d python310Packages.ansible-compat: 2.2.1 -> 2.2.3
f7431885c06 irssi: 1.4.2 -> 1.4.3
824a1239312 kubecfg: 0.27.0 -> 0.28.0 (#198344)
d12a130620a prom2json: 1.3.0 to 1.3.2 (#198809)
b6f4a9ea064 python310Packages.aioesphomeapi: 11.2.0 -> 11.4.1
ce890b26c9d python310Packages.pyopenuv: 2022.04.0 -> 2022.10.0
d68e6bd1cf3 grcov: 0.8.12 -> 0.8.13
15a051a5b64 Merge pull request #198807 from r-ryantm/auto-update/numix-icon-theme-square
60934e7c64a Merge pull request #198808 from r-ryantm/auto-update/numix-icon-theme-circle
194c35c5e49 Merge master into staging-next
ec9b92c9f12 linux_xanmod_latest: 6.0.0 -> 6.0.6
c8ef9c5b834 jgmenu: 4.4.0 -> 4.4.1
17e74dede35 jgmenu: add update script
ebc901cc8ee linux_xanmod: 5.15.70 -> 5.15.75
94a14097038 linux_xanmod_stable: remove
0a242b15735 linux_xanmod_tt: remove
3b06cec152a oh-my-zsh: 2022-10-25 -> 2022-10-30
204fa120175 php.packages.psalm: 4.25.0 → 4.29.0
b7fddb65f4b Merge pull request #198777 from NixOS/kernel-updates
e86a2ff7fed linux/hardened/patches/6.0: 6.0.5-hardened1 -> 6.0.6-hardened1
0b4bc71ea22 linux/hardened/patches/5.4: 5.4.220-hardened1 -> 5.4.221-hardened1
...skipping...
017b667099a zlib: 1.2.12 -> 1.2.13
3d61633563f libvorbis: Add comment on -mno-ieee-fp flag strip
2e3eff3ed06 libvorbis: Revert formatting. Revert to HTTPS
fe552f1979a libvorbis: Remove flags not recognized by clang
91fe9fa60fd Merge pull request #187658 from SuperSandro2000/kernel-postpatch
79e8c7c80d9 Merge staging-next into staging
92e8a46d79f Merge staging-next into staging
08bf809ce97 Merge pull request #196038 from SuperSandro2000/c-ares-buildPackages
1e7b2e3dc58 Merge pull request #146871 from Grumbel/fix-guile-3.0
2fffc881d16 Merge pull request #196020 from mweinelt/cpython-2022-10-11
7578ab05c68 Merge pull request #179266 from dali99/libaom_static
ac2909a8eb4 gdb: disable werror
e4dc7949dca Merge staging-next into staging
e0d4d69e9dd Merge pull request #172091 from SuperSandro2000/git-jump
000e115d02d kernel: move prePatch to postPatch to not mess with patches
f255e826ecb c-ares: don't inherit buildPackages from top-level
724efe9dad5 Merge staging-next into staging
e89499406d0 llvmPackages.compiler-rt: Backported X86 support
997b80d632a python39: 3.9.14 -> 3.9.15
a88ce6dc0b5 python310: 3.10.7 -> 3.10.8
ab7241de71f llvmPackages_10.compiler-rt: Add i486, i586, i686
2000ae54295 llvmPackages_11: Add `$rsrc/lib` to default cflags
e1b98ac2829 llvmPackages_11.compiler-rt: Link crtbeginS.o and crtendS.o
5989c9d76c5 llvmPackages_11.compiler-rt: Add i486, i586, i686 to X86 family. Expose ix86 family builtins.
e206a56eb1f wayland-protocols: 1.26 -> 1.27
00e5a559099 Merge staging-next into staging
cede056bdd8 python3.pkgs.watchdog: backport upstream fix for broken test on musl (#195698)
f61d6179fab Merge pull request #195915 from marsam/update-nodejs
a2af573860f Merge staging-next into staging
d8043fe30ee nodejs-18_x: 18.10.0 -> 18.11.0
faddae9ab38 nodejs-16_x: 16.17.1 -> 16.18.0
97801f17cd2 Merge staging-next into staging
7e3b8ad4905 python310Packages.protobuf: remove old and no longer required code
394cc59062d libaom: specify meta.outputsToInstall
9ccaecf0e71 libaom: fix static compilation
2f64f1b159a python310Packages.mdurl: 0.1.1 -> 0.1.2
df9aed9107a python310Packages.frozenlist: 1.3.0 -> 1.3.1
c008b89bcce python3Packages.grpcio-status: 1.48.1 -> 1.49.1
e582c4fb64a python3Packages.grpcio-tools: 1.48.1 -> 1.49.1
d8a53aa20c7 python3Packages.grpcio: remove armv6l build fix
d86e0e4f6c1 grpc: 1.48.1 -> 1.49.1
7399b9f0cf9 abseil-cpp_202206: init at 20220623.1
93aeabb55a4 espeak-ng: 1.50 -> 1.51
c46dd3961d4 nodePackages.coc-ltex: init at 13.1.0
8224781cb03 matrix-appservice-discord: remove references to node-sources
d937f6fc2fa cc-wrapper: remove duplicate C{C,XX}${role_post}
941367cba59 linuxPackages_5_4.wireguard: fix cross build
32cfc505c69 linuxPackages.wireguard: 1.0.20211208 -> 1.0.20220627
956555eca7a find-tarballs.nix: isPatch should be defined only when postFetch is not empty
f0e4074eea5 copy-tarballs.pl: skip files that are patches
e9b835d9752 find-tarballs.nix: add a new attribute and include patches files
f2fffabd6b6 libaio: 0.3.112 -> 0.3.113
59547cb543a python310Packages.wasabi: 0.9.1 -> 0.10.1
a5361b31a1b enchant: 2.3.2 -> 2.3.3
0ca06156c7f git: add git-jump to PATH
2bd3cb67b76 guile: fix non-existing libunistring include path
```
```
git log --oneline   d40fea..9d2888 | grep kernel
c459a3638a5 Merge pull request #198992 from lovesegfault/kernel-drop-eol
d666b6c19a4 linuxKernel.kernels.linux_testing_bcachefs: 2022-09-28 -> 2022-10-31
8cc5d8e32a6 linuxKernel.kernels.linux_5_19: drop
cce5b627399 linuxKernel.kernels.linux_testing: 6.0-rc5 -> 6.1-rc3
b7fddb65f4b Merge pull request #198777 from NixOS/kernel-updates
91fe9fa60fd Merge pull request #187658 from SuperSandro2000/kernel-postpatch
000e115d02d kernel: move prePatch to postPatch to not mess with patches
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.76, NixOS, 22.11 (Raccoon), 22.11.20221104.2c86a19`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(wogan): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199828
