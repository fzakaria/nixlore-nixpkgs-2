From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extra-utils/util-linux: not reproducible
Date: Thu, 17 Nov 2022 12:22:58 +0000
Message-ID: <201145.c1318559539@nixpkgs.nixlore.dev>
In-Reply-To: <201145@nixpkgs.nixlore.dev>
References: <201145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201145#issuecomment-1318559539
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect with building `extraUtils` only was more successful. f58fea6249f0a31e3787dd4be539b917adfdfb7f is the first bad commit (Merge pull request #184266, libaio: 0.3.112 -> 0.3.113). With this commit
```sh
nix-build ./nixos --arg configuration '{
  imports = [ ./nixos/modules/installer/cd-dvd/installation-cd-minimal.nix ];
}' -A config.system.build.extraUtils
nix-build --check --keep-failed "$(nix-store -q --deriver ./result)"
```
fails, while both parents succeed. So far, I don't see why. More investigation needed.
