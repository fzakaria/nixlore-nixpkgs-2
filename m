From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/dendrite: init
Date: Thu, 13 May 2021 17:39:44 +0000
Message-ID: <121777.rc631985436@nixpkgs.nixlore.dev>
In-Reply-To: <121777.rc631958170@nixpkgs.nixlore.dev>
References: <121777@nixpkgs.nixlore.dev> <121777.rc631958170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121777#discussion_r631985436
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dendrite/default.nix b/pkgs/servers/dendrite/default.nix
> @@ -13,6 +13,8 @@ buildGoModule rec {
>  
>    vendorSha256 = "1l1wydvi0yalas79cvhrqg563cvs57hg9rv6qnkw879r6smb2x1n";
>  
> +  passthru.tests = nixosTests.dendrite;

This isn't true, but I've changed it to what you suggested:

```
pkgs/servers/web-apps/engelsystem/default.nix
40:  passthru.tests = nixosTests.engelsystem;

pkgs/servers/keycloak/default.nix
58:  passthru.tests = nixosTests.keycloak;

pkgs/servers/miniflux/default.nix
34:  passthru.tests = nixosTests.miniflux;

pkgs/servers/pinnwand/steck.nix
25:  passthru.tests = nixosTests.pinnwand;

pkgs/servers/pinnwand/default.nix
46:  passthru.tests = nixosTests.pinnwand;

pkgs/servers/nextcloud/default.nix
16:    passthru.tests = nixosTests.nextcloud;

pkgs/applications/audio/musescore/default.nix
44:  passthru.tests = nixosTests.musescore;

pkgs/applications/networking/irc/convos/default.nix
83:  passthru.tests = nixosTests.convos;

pkgs/applications/misc/keepassx/community.nix
123:  passthru.tests = nixosTests.keepassxc;

pkgs/os-specific/linux/firejail/default.nix
72:  passthru.tests = nixosTests.firejail;

pkgs/os-specific/linux/usbguard/default.nix
77:  passthru.tests = nixosTests.usbguard;

pkgs/tools/security/bitwarden_rs/vault.nix
19:  passthru.tests = nixosTests.bitwarden;

pkgs/tools/security/bitwarden_rs/default.nix
38:  passthru.tests = nixosTests.bitwarden;
```
