From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.adv_cmds: fix build
Date: Mon, 09 Nov 2020 17:12:55 +0000
Message-ID: <103180.c724149945@nixpkgs.nixlore.dev>
In-Reply-To: <103180@nixpkgs.nixlore.dev>
References: <103180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103180#issuecomment-724149945
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So installation was broken when implemented 4f522648cbb80a3f733ac33898191106c5eb1ec2, but I suppose it would only fail the build after #72347. Other places seem to have been fixed (e.g. ed6148726b9e9b2f6edf38e889dc39c28648dda4):

```
# grep -r 'install -D $f' .   
./pkgs/os-specific/darwin/apple-source-releases/shell_cmds/default.nix:        install -D $f $out/usr/bin/$(basename $f)
./pkgs/os-specific/darwin/apple-source-releases/network_cmds/default.nix:        install -D $f $out/bin/$(basename $f)
./pkgs/os-specific/darwin/apple-source-releases/adv_cmds/default.nix:        install -D $f $out/bin/$(basename $f)
./pkgs/os-specific/darwin/apple-source-releases/text_cmds/default.nix:        install -D $f $out/bin/$(basename $f)
./pkgs/os-specific/darwin/apple-source-releases/basic_cmds/default.nix:        install -D $f $out/bin/$(basename $f)
./pkgs/os-specific/darwin/apple-source-releases/system_cmds/default.nix:          install -D $f $out/share/man/man$n/$(basename $f)
./pkgs/os-specific/darwin/apple-source-releases/developer_cmds/default.nix:        install -D $f $out/bin/$(basename $f)
./pkgs/os-specific/darwin/apple-source-releases/diskdev_cmds/default.nix:        install -D $f $out/bin/$(basename $f)
./pkgs/os-specific/darwin/apple-source-releases/file_cmds/default.nix:        install -D $f $out/bin/$(basename $f)
#
```
```
# grep -r 'install -D $file' .
#
```
