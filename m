From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/testing: Switch from black to pyflakes
Date: Sat, 08 May 2021 19:29:58 +0000
Message-ID: <122201.c835483036@nixpkgs.nixlore.dev>
In-Reply-To: <122201@nixpkgs.nixlore.dev>
References: <122201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122201#issuecomment-835483036
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While running one build, I still see a spurious:

```console
running tests
Success: no issues found in 1 source file(B
All done! ✨ 🍰 ✨
1 file would be left unchanged.
```

It would be nice (to have), if you could make some well styled message to give a little better context to it.

---

**Otherwise, succeeded without any erro**r:

```console
$ MYPREFIX=d NIXPKGS_ALLOW_INSECURE=1 NIXPKGS_ALLOW_UNFREE=1 nix-build --expr 'let pkgs = import ./. { config.allowUnfree = true; }; in pkgs.lib.mapAttrs (k: v: if pkgs.lib.strings.hasPrefix "'${MYPREFIX}'" k && v?driver then v.driver else null) pkgs.nixosTests'
/nix/store/558hp48mbipmh1cb992dp8fknf8avbb8-nixos-test-driver-deluge
/nix/store/4m2n88zxyxlqbmddg2yvm1iyp3x8080w-nixos-test-driver-dhparams
/nix/store/wcyhxp7v1lb4gjh3rgds3kcl2a8z20mk-nixos-test-driver-discourse
/nix/store/3718945iz2snkn76qx31b9g8wzkl6ynb-nixos-test-driver-dnscrypt-proxy2
/nix/store/zbz32ll15m76ab6mlqvxidha3x4w7wqq-nixos-test-driver-dnscrypt-wrapper
/nix/store/1xams6z45m9jkzwji2p0l9lqdwp8ncy8-nixos-test-driver-doas
/nix/store/f68vcgwfas4si5dy0j4zs2mcjwcilykn-nixos-test-driver-docker
/nix/store/f68vcgwfas4si5dy0j4zs2mcjwcilykn-nixos-test-driver-docker
/nix/store/p4l3y6m5ai59mnb7ln135ar77kb6166r-nixos-test-driver-docker-registry
/nix/store/4k5rxasrhzwi8c58d5qxhxhbgm9iv6r3-nixos-test-driver-docker-tools
/nix/store/nzi8mmw1119b90kqpcpfcsy7hi5a9rwd-nixos-test-driver-docker-tools
/nix/store/0p9y7va49d8zjlw8n7vhd3429v1f3yqr-nixos-test-driver-docker-tools-overlay
/nix/store/s3ydgd2f94vkl9mry3wzr807qgqik1a7-nixos-test-driver-documize
/nix/store/qd8aryv25hdbv3srkd6l81icg7cxxgcg-nixos-test-driver-dokuwiki
/nix/store/mbm4qjmavgxcvkb7h2mcxj9fz7h9r37k-nixos-test-driver-dovecot
```

I've seen those, without any context. So it's unclear whether they are related and what this is supposed to tell me.
```console
building '/nix/store/pp9npy97mjmsz2mj219r06v47mdq8c7j-nginx.conf.drv'...

==================== Results ===================
No issues found.

==================== Summary ===================
Total issues:
    Unspecified: 0
    Low: 0
    Medium: 0
    High: 0

building '/nix/store/wjv3phkk03v2gv0pnkj4h1qsyd4qg5jb-nginx.conf.drv'...

==================== Results ===================
No issues found.

==================== Summary ===================
Total issues:
    Unspecified: 0
    Low: 0
    Medium: 0
    High: 0

```
