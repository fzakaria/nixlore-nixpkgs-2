From: "ThibautMarty" <ThibautMarty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/swap: add options option
Date: Sat, 10 Jul 2021 09:47:55 +0000
Message-ID: <128032.c877608124@nixpkgs.nixlore.dev>
In-Reply-To: <128032@nixpkgs.nixlore.dev>
References: <128032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128032#issuecomment-877608124
X-GitHub-Login: ThibautMarty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM.

Aside note: you could avoid copy/pasting the `nonEmptyStr` function by reusing the `fileSystems.<name>.options` type.
This is doable with:
```
type = (options'.fileSystems.type.getSubOptions options.loc).options.type
```
where `options'` is the top-level `option` attribute (as argument of the main function in the file, not the `swapCfg` function).

However, this goes a bit in the module system's internal and I don't find any instance of this in nixpkgs (there's one in `nixos/modules/services/networking/searx.nix` but without submodule) and I'm not sure about the `options.loc` argument (changing values does not seem to change the error messages though).
We should find an elegant solution to reuse options and/or types as this is not the first time I see this problem in nixpkgs (and home-manager). This is beyond the scope of this PR anyway.
