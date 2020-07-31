From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.binwalk: add dependencies
Date: Fri, 31 Jul 2020 14:23:29 +0000
Message-ID: <94268.c667145823@nixpkgs.nixlore.dev>
In-Reply-To: <94268@nixpkgs.nixlore.dev>
References: <94268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94268#issuecomment-667145823
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer Interesting...

It did "solve my issue" (i.e., I can extract the content of a CramFs image using `binwalk`).
```shell
$ nix-shell -p 'python3.withPackages(ps: with ps; [binwalk])' --run "binwalk -e firmwares/FW_BU-2015_1.03.18_2014-06-05"

DECIMAL       HEXADECIMAL     DESCRIPTION
--------------------------------------------------------------------------------
128           0x80            CramFS filesystem, little endian, size: 9912320, version 2, sorted_dirs, CRC 0xCA750C65, edition 0, 5736 blocks, 607 files
```

However, `cramfsswap` and `cramfsck` are not available:
```shell
$ nix-shell -p 'python3.withPackages(ps: with ps; [binwalk])' --run "cramfsswap"
/tmp/nix-shell-20130-0/rc: line 1: cramfsswap: command not found
$ nix-shell -p 'python3.withPackages(ps: with ps; [binwalk])' --run "cramfsck" 
/tmp/nix-shell-20177-0/rc: line 1: cramfsck: command not found
```

I wonder how `binwalk` ended up working at all :thinking:
