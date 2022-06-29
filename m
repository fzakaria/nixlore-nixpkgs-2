From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule doesn't propagate buildInputs
Date: Wed, 29 Jun 2022 09:48:06 +0000
Message-ID: <179550.c1169771460@nixpkgs.nixlore.dev>
In-Reply-To: <179550@nixpkgs.nixlore.dev>
References: <179550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179550#issuecomment-1169771460
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no reference of `buildInputs` in `buildGoModule` because it does not need special handling, the one in `buildGoPackage` is also extraneous and can be removed.

Back to your qestion, to make the binaries available to your go program at runtime, putting them in `buildInputs` just won't work, you need to instead wrap your program as such:
```nix
postInstall = ''
  wrapProgram $out/bin/pan --suffix PATH : ${gnupg}/bin
'';
```
(or `--prefix` if it better suits)
