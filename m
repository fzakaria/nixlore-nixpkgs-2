From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsMusl.pkgsStatic.stdenv is broken
Date: Wed, 03 Mar 2021 05:46:48 +0000
Message-ID: <114510.c789452439@nixpkgs.nixlore.dev>
In-Reply-To: <114510@nixpkgs.nixlore.dev>
References: <114510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114510#issuecomment-789452439
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Definitions:

 - https://github.com/NixOS/nixpkgs/blob/b1e00e453be48aa4c152b4f3afb1baabdb1f716d/pkgs/top-level/stage.nix#L161-L179
 - https://github.com/NixOS/nixpkgs/blob/b1e00e453be48aa4c152b4f3afb1baabdb1f716d/pkgs/top-level/stage.nix#L212-L231

I guess one difference is the *possible* use of `localSystem` in `pkgsMusl` rather than `crossSystem`

Though I don't really grok how this "resets" `pkgsMusl`... I guess `nixpkgsFun` does not compose recursively on all attributes of the platform?

Should `pkgsStatic` also do `if stdenv.hostPlatform == stdenv.buildPlatform then "localSystem" else "crossSystem"`? Or is it that `pkgsMusl` should always cross? (probably not)
