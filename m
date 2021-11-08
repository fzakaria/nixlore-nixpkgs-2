From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] imgbrd-grabber: 7.5.1 -> 7.6.2
Date: Mon, 08 Nov 2021 20:56:19 +0000
Message-ID: <142372.c963565389@nixpkgs.nixlore.dev>
In-Reply-To: <142372@nixpkgs.nixlore.dev>
References: <142372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142372#issuecomment-963565389
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, not sure what's best in this case, but upstream _does_ specify `typescript-4.3.5` in the primary [`package.json`](https://github.com/Bionus/imgbrd-grabber/blob/b4e40fbdbd31f3ebeff7ec557322ed21c0c2d222/src/sites/package.json#L20)

If we pin to `4.3.5`, the `typescript-4.4` patch should not be necessary.

TypeScript version override example
```nix
let
  typescript_pin = typescript.override {
    version = "4.3.5";
    src = fetchurl {
      url = "https://registry.npmjs.org/typescript/-/typescript-4.3.5.tgz";
      sha512 = "DqQgihaQ9cUrskJo9kIyW/+g0Vxsk8cDtZ52a3NGh0YNTfpUSArXSohyUGnvbPazEPLu398C0UxmKSOrPumUzA==";
    };
  };
in
```
