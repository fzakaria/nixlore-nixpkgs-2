From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: playwright
Date: Sat, 11 Feb 2023 10:26:20 +0000
Message-ID: <215450.c1426688325@nixpkgs.nixlore.dev>
In-Reply-To: <215450@nixpkgs.nixlore.dev>
References: <215450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215450#issuecomment-1426688325
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dammit, I forgot to add `makeWrapper` in my snippet. Try replacing the `runCommand` line with this:

`(runCommand "wrapped-playwright" { buildInputs = [ pkgs.makeWrapper ]; } ''`

Edit: If you want to learn more about `makeWrapper` and `runCommand`, have a look here: https://nixos.wiki/wiki/Nix_Cookbook (See the section on wrapping packages)
