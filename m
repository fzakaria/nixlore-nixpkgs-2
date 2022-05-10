From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: 1.4.00.26453 -> 1.5.00.10453
Date: Tue, 10 May 2022 10:01:10 +0000
Message-ID: <170863.c1122183874@nixpkgs.nixlore.dev>
In-Reply-To: <170863@nixpkgs.nixlore.dev>
References: <170863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170863#issuecomment-1122183874
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey hi!

I'm not able to do `nixos-rebuild` with the latest `nixos-unstable` commit 2a3aac479caeba0a65b2ad755fe5f284f1fde74d.

Its blocking when installing Teams, do you have any clue what it could be ?

```
$ sudo nixos-rebuild switch --upgrade-all --flake github:drupol/nixos-x260                                                                                                                            
building the system configuration...
error: builder for '/nix/store/p928mj0z0qjm7im0i6gafckiylxpnlvp-teams-1.5.00.10453.drv' failed with exit code 1;
       last 10 log lines:
       > Adding runtime dependencies to RPATH of Node module /nix/store/4g2smhfmjq3grq8ac0zwgl8jip9p4rb3-teams-1.5.00.10453/opt/teams/resources/app.asar.unpacked/node_modules/native-utils/build/Release/native-utils.node
       > Adding runtime dependencies to RPATH of Node module /nix/store/4g2smhfmjq3grq8ac0zwgl8jip9p4rb3-teams-1.5.00.10453/opt/teams/resources/app.asar.unpacked/node_modules/slimcore/bin/trouter-client.node
       > Adding runtime dependencies to RPATH of Node module /nix/store/4g2smhfmjq3grq8ac0zwgl8jip9p4rb3-teams-1.5.00.10453/opt/teams/resources/app.asar.unpacked/node_modules/slimcore/bin/slimcore.node
       > Adding runtime dependencies to RPATH of Node module /nix/store/4g2smhfmjq3grq8ac0zwgl8jip9p4rb3-teams-1.5.00.10453/opt/teams/resources/app.asar.unpacked/node_modules/slimcore/bin/sharing-indicator.node
       > Adding runtime dependencies to RPATH of Node module /nix/store/4g2smhfmjq3grq8ac0zwgl8jip9p4rb3-teams-1.5.00.10453/opt/teams/resources/app.asar.unpacked/node_modules/slimcore/bin/platform.node
       > Adding runtime dependencies to RPATH of Node module /nix/store/4g2smhfmjq3grq8ac0zwgl8jip9p4rb3-teams-1.5.00.10453/opt/teams/resources/app.asar.unpacked/node_modules/@microsoft/fasttext-languagedetector/build/Release/fastText-languagedetector.node
       > Adding runtime dependencies to RPATH of Node module /nix/store/4g2smhfmjq3grq8ac0zwgl8jip9p4rb3-teams-1.5.00.10453/opt/teams/resources/app.asar.unpacked/node_modules/media-hid/build/Release/media-hid.node
       > Adding runtime dependencies to RPATH of Node module /nix/store/4g2smhfmjq3grq8ac0zwgl8jip9p4rb3-teams-1.5.00.10453/opt/teams/resources/app.asar.unpacked/node_modules/@msteams/node-locale-info-provider/build/Release/node-locale-info-provider.node
       > Adding runtime dependencies to RPATH of Node module /nix/store/4g2smhfmjq3grq8ac0zwgl8jip9p4rb3-teams-1.5.00.10453/opt/teams/resources/app.asar.unpacked/node_modules/@msteams/electron-modules-package-utils/build/Release/package-utils.node
       > consumeEntire(): ERROR: Input null bytes, won't process
       For full logs, run 'nix log /nix/store/p928mj0z0qjm7im0i6gafckiylxpnlvp-teams-1.5.00.10453.drv'.
error: 1 dependencies of derivation '/nix/store/g09zxhng4v08bahjhlq3iaqhrav63yw5-man-paths.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3q9pp8i9bl8mkkyn2wmw1wkhhqihiqca-system-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mk1c082rmrcfzvapwls3l3qc2gyh7inn-teams-1.5.00.10453_fish-completions.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dvf6y7s126yg4z6a0p4g61kagj4w6hqk-nixos-system-x260-22.05.20220509.2a3aac4.drv' failed to build
$                       
```

Looks like the source of the erorr message comes from here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/generic/setup.sh#L748
