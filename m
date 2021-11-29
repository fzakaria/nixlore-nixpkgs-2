From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 14.4.2 -> 14.5.0
Date: Mon, 29 Nov 2021 19:24:39 +0000
Message-ID: <147848.c981943636@nixpkgs.nixlore.dev>
In-Reply-To: <147848@nixpkgs.nixlore.dev>
References: <147848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147848#issuecomment-981943636
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I was on a different branch, nevermind. But anyway, now I ran into this,

```
mak@build-worker-01:~/nixpkgs $ nix-build nixos/tests/gitlab.nix
[--CUT--]
copying path '/nix/store/fkx7kgqi9yqjig6nmyiqja7fpf7n8jld-etc' to 'local'...
copying path '/nix/store/a1gcwcbb9dc2hqsd3biix0ha7m71qsdp-nixos-system-gitlab-22.05pre-git' to 'local'...
installation finished!
error: experimental Nix feature 'nix-command' is disabled; use '--extra-experimental-features nix-command' to override
error: builder for '/nix/store/bwas640rcbk505mn8chbzxsi66f33k99-nixos-disk-image.drv' failed with exit code 1;
       last 10 log lines:
       > copying path '/nix/store/0a17862zc1d89b2ciplcdr0a6m9gyj45-unit-serial-getty-.service' to 'local'...
       > copying path '/nix/store/ya5m1zj0gagab1462nbd7cl99wzd0nkb-unit-nixos-activation.service' to 'local'...
       > copying path '/nix/store/195wahpfbl1ixkpcpdiir8a4xnxx7lgq-unit-systemd-fsck-.service' to 'local'...
       > copying path '/nix/store/pj2k4yvzhqjgs44j3lfy944vqk085ks3-unit-systemd-udevd.service' to 'local'...
       > copying path '/nix/store/7ll79d9wvkcafvjcwqyp6gs8gxx1x9sm-user-units' to 'local'...
       > copying path '/nix/store/0vxkygivwrdfvkxv532lpgfr52hm6axp-system-units' to 'local'...
       > copying path '/nix/store/fkx7kgqi9yqjig6nmyiqja7fpf7n8jld-etc' to 'local'...
       > copying path '/nix/store/a1gcwcbb9dc2hqsd3biix0ha7m71qsdp-nixos-system-gitlab-22.05pre-git' to 'local'...
       > installation finished!
       > error: experimental Nix feature 'nix-command' is disabled; use '--extra-experimental-features nix-command' to override
       For full logs, run 'nix log /nix/store/bwas640rcbk505mn8chbzxsi66f33k99-nixos-disk-image.drv'.
error: 1 dependencies of derivation '/nix/store/j5kyva5y3pvbnh2ngc01mvjzlhrf6vxx-run-nixos-vm.drv' failed to build
error: 1 dependencies of derivation '/nix/store/2mssxfdcf806sd66000w6162anlhh8ky-nixos-vm.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0pvprcx64p5fshwbmaajhpimlsbajdi8-nixos-test-driver-gitlab.drv' failed to build
error: 1 dependencies of derivation '/nix/store/wjvfv891lx76qn2qxzwazz356ynpz2na-vm-test-run-gitlab.drv' failed to build
```

which is a bit weird since I am using `nix-build` to build the test. I recently updated my machine to the `release-21.11` channel which includes Nix 2.4 per default (EDIT: not anymore ^^). I do have enabled
```
nix.extraOptions = ''
    experimental-features = nix-command
  '';
```
in my system configuration, though.
