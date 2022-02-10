From: "yipengsun" <yipengsun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luaPackages.vicious: Missing Dependencies
Date: Thu, 10 Feb 2022 15:11:33 +0000
Message-ID: <158245.c1035035048@nixpkgs.nixlore.dev>
In-Reply-To: <158245@nixpkgs.nixlore.dev>
References: <158245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158245#issuecomment-1035035048
X-GitHub-Login: yipengsun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `vicious` is not a `lua` package, we can do something like this:

```nix
{ pkgs, ... }:

# pretend viciousFake is just a regular package

let
  viciousFakeWrapped = pkgs.symlinkJoin {
    name = "vicious-wrapped";
    paths = [ pkgs.awesome pkgs.viciousFake pkgs.alsa-utils ];
    buildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      for prog in awesome; do
        wrapProgram "$out/bin/$prog" --set PATH "$out/bin"
      done
    '';
  };
in

{
  environment.systemPackages = [ viciousFakeWrapped ];
}
```

But I don't think that works in this case (you can always wrap `awesome`
itself, but then `vicious` would still have missing runtime dependencies).

For me, I also use `lain`, which requires `lua 5.3`, so I have to add it 
in an overlay:

```nix
final: prev: {
  lua5_3 = prev.lua5_3.override {
    packageOverrides = luafinal: luaprev: {
      lain = luaprev.toLuaModule (prev.stdenv.mkDerivation {
        pname = "lain";
        version = "unstable-20210925";

        src = prev.fetchFromGitHub {
          owner = "lcpz";
          repo = "lain";
          rev = "4933d6";
          sha256 = "NPXsgKcOGp4yDvbv/vouCpDhrEcmXsM2I1IUkDadgjw=";
        };

        buildInputs = [ luaprev.lua ];

        installPhase = ''
          mkdir -p $out/lib/lua/${luaprev.lua.luaversion}/
          cp -r . $out/lib/lua/${luaprev.lua.luaversion}/lain/
          printf "package.path = '$out/lib/lua/${luaprev.lua.luaversion}/?/init.lua;' ..  package.path\nreturn require((...) .. '.init')\n" > $out/lib/lua/${luaprev.lua.luaversion}/lain.lua
        '';
      });
    };
  };
}
```

But I'm sure how to add these optional dependencies (like `hddtemp`) to 
`vicious` and make them user-customizable.

(The idea is: I want to get updates from `nixpkgs` so I don't need
to update them myself, but I also want to turn off some of the optional
features that the `vicious` may provide easily in an overlay).
