From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] thunderbird: 78.13.0 -> 91.0 and use firefox expression
Date: Tue, 17 Aug 2021 17:44:29 +0000
Message-ID: <130116.c900504804@nixpkgs.nixlore.dev>
In-Reply-To: <130116@nixpkgs.nixlore.dev>
References: <130116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130116#issuecomment-900504804
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit 711d674e1322a8ccdbf985322468da87a141bc9c has broken my usage of @colemickens Firefox flake ( https://github.com/colemickens/flake-firefox-nightly ) and stopped me advancing to later versions of nixpkgs whilst it is in my systemPackages.

Building from `5e1559de12a3af65005a8ed5e7ee0325890ce60d` (the hash prior to this PR/Merge) allows my system to build, but building on 711d674e1322a8ccdbf985322468da87a141bc9c produces the following:
```

[nix-shell:/etc/nixos/nixcfg]# nixos-rebuild switch --override-input nixpkgs github:nixos/nixpkgs/711d674e1322a8ccdbf985322468da87a141bc9c --flake github:matthewcroughan/nixcfg/0e461fe24f21b696ac47c9659f43971ccfd847f1#t480
building the system configuration...
trace: warning: matthew profile: Specifying sway.config.bars[].fonts as a list is deprecated. Use the attrset version instead.
error: 'wrapper' at /nix/store/8y7mq9zb71n2wyn58r4whddw49sha2s7-source/pkgs/applications/networking/browsers/firefox/wrapper.nix:23:5 called with unexpected argument 'browserName'

       at /nix/store/8y7mq9zb71n2wyn58r4whddw49sha2s7-source/lib/customisation.nix:69:16:

           68|     let
           69|       result = f origArgs;
             |                ^
           70|
(use '--show-trace' to show detailed location information)
```

### Working
`nix build github:matthewcroughan/nixcfg/0e461fe24f21b696ac47c9659f43971ccfd847f1#nixosConfigurations.t480.config.system.build.vm --override-input nixpkgs github:nixos/nixpkgs/5e1559de12a3af65005a8ed5e7ee0325890ce60d`

### Not Working
`nix build github:matthewcroughan/nixcfg/0e461fe24f21b696ac47c9659f43971ccfd847f1#nixosConfigurations.t480.config.system.build.vm --override-input nixpkgs github:nixos/nixpkgs/711d674e1322a8ccdbf985322468da87a141bc9c`
