From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-x: init at v2023.10.06
Date: Mon, 02 Oct 2023 15:50:24 +0000
Message-ID: <258301.c1743273102@nixpkgs.nixlore.dev>
In-Reply-To: <258301@nixpkgs.nixlore.dev>
References: <258301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258301#issuecomment-1743273102
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah whoops, right. You'll need to use [`makeWrapper`](https://nixos.org/manual/nixpkgs/stable/#fun-makeWrapper) / `wrapProgram` then, i.e:
```nix
nativeBuildInputs = [
  makeWrapper
];

postInstall = ''
  wrapProgram $out/bin/dosbox-x \
    --prefix PATH : ${lib.makeBinPath [ yad ]}
'';
```
… or browse the source code, find the places where such binaries are listed and expand the relative, PATHed `yad` to an absolute, nix-expanded `${lib.getExe yad}` to hardcode their locations.
