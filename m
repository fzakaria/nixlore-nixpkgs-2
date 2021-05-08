From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/testing: Switch from black to pyflakes
Date: Sat, 08 May 2021 20:56:16 +0000
Message-ID: <122201.c835510181@nixpkgs.nixlore.dev>
In-Reply-To: <122201@nixpkgs.nixlore.dev>
References: <122201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122201#issuecomment-835510181
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With: https://github.com/xoe-labs/nixpkgs/commit/e5dd8fe94f3eadb0b0f63fb0afa386cb4dfe3bf2

```console
$ MYPREFIX=j NIXPKGS_ALLOW_INSECURE=1 NIXPKGS_ALLOW_UNFREE=1; nix-build --expr 'let pkgs = import ./. { config.allowUnfree = true; }; in pkgs.lib.mapAttrs (k: v: if pkgs.lib.strings.hasPrefix "'${MYPREFIX}'" k && v?driver then v.driver else null) pkgs.nixosTests'
[ ... ]
/nix/store/2amzi8y2j2crf00ai0slyd9zq3pqsq63-nixos-test-driver-jackett
/nix/store/zqd9ahb7c92anl6dxb1v5xm0knpna3zn-nixos-test-driver-jellyfin
/nix/store/4icp3i2sk0lnmp8hwycdc6ahr3xyhfk0-nixos-test-driver-jenkins
/nix/store/j2wk9hjwsdymp68f8ja3nb34ahsyr1sq-nixos-test-driver-jirafeau
/nix/store/fk1piknvj6iv8zwb2s3237jb2j8ykh6m-nixos-test-driver-jitsi-meet
```
