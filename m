From: "gin66" <gin66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] wg-netmanager: init at 0.3.6
Date: Thu, 20 Jan 2022 22:48:34 +0000
Message-ID: <155149.c1017994838@nixpkgs.nixlore.dev>
In-Reply-To: <155149@nixpkgs.nixlore.dev>
References: <155149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155149#issuecomment-1017994838
X-GitHub-Login: gin66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the hint, how to build system locally. So I have added in the configuration.nix:
```
services.wg-netmanager.enable = true;
```
And yeah, it did not work. So I had to remove serviceFile with another patch. Now I am stumbled at this error:
```
       … while evaluating the attribute 'text' of the derivation 'unit-wg-netmanager.service'

       at /home/jochen/src/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:205:7:

          204|     // (lib.optionalAttrs (attrs ? name || (attrs ? pname && attrs ? version)) {
          205|       name =
             |       ^
          206|         let
```
This error is the only reference to my module and none of the long error chain gives a tiny hint about the problem or its location.

Any clue ?
