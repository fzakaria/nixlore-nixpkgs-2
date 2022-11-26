From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebkit marked as insecure causes nixos-unstable to fail evaluation for dbus
Date: Sat, 26 Nov 2022 21:16:58 +0000
Message-ID: <203111.c1328116015@nixpkgs.nixlore.dev>
In-Reply-To: <203111@nixpkgs.nixlore.dev>
References: <203111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203111#issuecomment-1328116015
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking for Qt5, I see that my version of `nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-gnome.nix` has Qt5 in it but I am not building the derivation from that. I am building [this](https://github.com/ExpidusOS/sdk/blob/master/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares-genesis.nix) which does not mention Qt5 anywhere. Not sure how Qt5 is being included and `nix repl` doesn't show why.
```
nix-repl> nixosConfigurations.x86_64-linux.config.services.dbus.packages
[ «derivation /nix/store/kigxqgcsxag7zalmm290hw4fpaal8iny-gdm-43.0.drv» «derivation /nix/store/ywr7nyk452cwsmmbg817xsjx5kikb3sl-colord-1.4.6.drv» «derivatiotrace: Obsolete option `system.nixos.version' is used. It was renamed to `system.expidus.version'.
trace: Obsolete option `system.nixos.codeName' is used. It was renamed to `system.expidus.codeName'.
trace: Obsolete option `system.nixos.revision' is used. It was renamed to `system.expidus.revision'.
«derivation /nix/store/zwvnpmqawll7a8bn30rdmhd8zgcakh6a-system-path.drv» «derivation /nix/store/x8ssis4l302kfav85q8sh0d43vvn55v5-modemmanager-1.18.12.drv» «derivation /nix/store/yqs5ngpi3vfwykkqn6hmsgi7ml5csxdf-networkmanager-1.40.2.drv» «derivation /nix/store/mls8461nrc052wp5ligd0zizfxjfmnni-NetworkManager-fortisslvpn-gnome-1.4.0.drv» «derivation /nix/store/7fi4iqzszz3a3hwdl5qn1d9ghvjl8yh1-NetworkManager-iodine-gnome-unstable-2019-11-05.drv» «derivation /nix/store/y88llh20gsnvm5pvq803hlnvpjdxvhyk-NetworkManager-l2tp-gnome-1.20.4.drv» «derivation /nix/store/rpjw5dlzpnax1bp8w9x6ysf3dby8jzrq-NetworkManager-openconnect-1.2.8.drv» «derivation /nix/store/q3yzc2a14hcl4i5fw4lkg42rjr2k2bhi-NetworkManager-openvpn-1.10.0.drv» «derivation /nix/store/z4wkl0py8hdx26xrklm933iqqkm95ncq-NetworkManager-vpnc-1.2.8.drv» «derivation /nix/store/56i8snafz5jnqxgwhw3v7884c4p2c5mn-NetworkManager-sstp-gnome-1.3.1.drv» «derivation /nix/store/djpj8ivv5d56rcvpagscf6vhbb1x6iy2-wpa_supplicant-2.10.drv» «derivation /nix/store/dx40kib2hgx4dd98jgrviyi4fvi7pdbn-upower-1.90.0.drv» «derivation /nix/store/v21qa2ss2qyzbd7j8km7f60m2flvll46-evolution-with-plugins.drv» «derivation /nix/store/173dk1rxgn2hvi77ljss4d309ynh0747-accountsservice-22.08.8.drv» «derivation /nix/store/c88kc754d09jzs2y965rf4cz1fcmw2k1-rtkit-0.13.drv» «derivation /nix/store/rnx4rz9q43nz2fcbwbsp21xl7kb7dwrv-polkit-121.drv» «derivation /nix/store/wnplwrip94gzvr2a09gf32hqb9fl595b-dconf-0.40.0.drv» «derivation /nix/store/bvv2l3n0442vr7rzc2nczgzj2r09zlir-ibus-with-plugins-1.5.27.drv» «derivation /nix/store/cpq28744s2q3k9wr13facsw95mgfkyxi-xdg-desktop-portal-1.15.0.drv» «derivation /nix/store/ps2082kgqzbkg78as5s3c1l3r9s50k67-xdg-desktop-portal-gtk-1.14.0.drv» «derivation /nix/store/51jk44hb4vq2byfxwm39ni8v3pydjkfc-xdg-desktop-portal-wlr-0.6.0.drv» «derivation /nix/store/bvv2l3n0442vr7rzc2nczgzj2r09zlir-ibus-with-plugins-1.5.27.drv» «derivation /nix/store/51jk44hb4vq2byfxwm39ni8v3pydjkfc-xdg-desktop-portal-wlr-0.6.0.drv» ]
```

I wasn't having this error until Wednesday of this week so I am unsure why this is all of a sudden a problem.
