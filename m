From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When using `python.withPackages` overrides are lost.
Date: Thu, 03 Feb 2022 12:58:39 +0000
Message-ID: <157958.c1028965016@nixpkgs.nixlore.dev>
In-Reply-To: <157958@nixpkgs.nixlore.dev>
References: <157958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157958#issuecomment-1028965016
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One can ask the question whether it should.

Not really clear to me, tbh. One could argue that you shouldn't use `pkgs` once you finalized with `withPackages`.

For now I as a workaround I just overwrite `pkgs`

```
python =
      let
        withPackages = python.withPackages (pythonPkgs: with pythonPkgs; [...]);
      in
      withPackages
        // { inherit (python) pkgs; };
```
