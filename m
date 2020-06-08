From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyaml: init at 6.2.5-1, update almost all luarocks generated packages
Date: Mon, 08 Jun 2020 20:25:52 +0000
Message-ID: <89632.c640867042@nixpkgs.nixlore.dev>
In-Reply-To: <89632@nixpkgs.nixlore.dev>
References: <89632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89632#issuecomment-640867042
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  extra args in the makefile could be passed to luarocks via an override so you dont need a manual one a priori.

@teto please do this:

1. Apply this diff on master:

```diff
diff --git i/pkgs/development/lua-modules/overrides.nix w/pkgs/development/lua-modules/overrides.nix
index 30be2c197a5..c88d375d5be 100644
--- i/pkgs/development/lua-modules/overrides.nix
+++ w/pkgs/development/lua-modules/overrides.nix
@@ -324,5 +324,10 @@ with super;
     nativeBuildInputs = [
       pkgs.pulseaudio pkgs.pkgconfig
     ];
+    extraVariables = {
+      INST_LIBDIR = "${placeholder "out"}/lib/lua/${lua.luaversion}";
+      INST_LUADIR = "${placeholder "out"}/share/lua/${lua.luaversion}";
+      LUA_BINDIR = "${placeholder "out"}/bin";
+    };
   });
 }
```

2. Then run:

```sh
ldd $(nix-build -A luajitPackages.pulseaudio)/lib/lua/5.1/pulseaudio.so
```

3. Then checkout https://github.com/NixOS/nixpkgs/pull/89767 and run again:

```sh
ldd $(nix-build -A luajitPackages.pulseaudio)/lib/lua/5.1/pulseaudio.so
```

And you should be able to see that `pulseaudio.so` is not linked almost at all in the (2) case while it should be linked in (3).
