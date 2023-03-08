From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ruby builds with modifications have mysterious build behaviour
Date: Wed, 08 Mar 2023 03:37:29 +0000
Message-ID: <220095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220095
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm seeing really stupid behaviour of Ruby build that I just can't explain.

I'm trying to add a feature to Ruby build, but kept running into a situation where I could never turn on the new option. Finally by minimising the changes, I found this:

### Steps To Reproduce
1. checkout commit b6cc2f2979a19ec2983cef156d5d44b2fe0e545f (nothing special about it, just the one I'm working with now)
2. `nix-shell -I nixpkgs=. -p 'ruby_3_1.override { jitSupport=true; }'`

```
configure flags: --prefix=/nix/store/cm5n5h9lbv4s66ldxckhba9l178f4srf-ruby-3.1.2 --bindir=/nix/store/cm5n5h9lbv4s66ldxckhba9l178f4srf-ruby-3.1.2/bin --sbindir=/nix/store/cm5n5h9lbv4s66ldxckhba9l178f4srf-ruby-3.1.2/sbin --includedir=/nix/store/cm5n5h9lbv4s66ldxckhba9l178f4srf-ruby-3.1.2/include --oldincludedir=/nix/store/cm5n5h9lbv4s66ldxckhba9l178f4srf-ruby-3.1.2/include --mandir=/nix/store/cm5n5h9lbv4s66ldxckhba9l178f4srf-ruby-3.1.2/share/man --infodir=/nix/store/cm5n5h9lbv4s66ldxckhba9l178f4srf-ruby-3.1.2/share/info --docdir=/nix/store/cm5n5h9lbv4s66ldxckhba9l178f4srf-ruby-3.1.2/share/doc/ruby --libdir=/nix/store/cm5n5h9lbv4s66ldxckhba9l178f4srf-ruby-3.1.2/lib --libexecdir=/nix/store/cm5n5h9lbv4s66ldxckhba9l178f4srf-ruby-3.1.2/libexec --localedir=/nix/store/cm5n5h9lbv4s66ldxckhba9l178f4srf-ruby-3.1.2/share/locale --enable-shared --enable-pthread --with-soname=ruby-3.1.2 --with-baseruby=/nix/store/h0c64dny7in619lxzi8bsszyac79i08b-ruby-3.1.2/bin/ruby --enable-jit-support --enable-install-doc --without-jemalloc --with-ridir=/nix/store/9d7440b7wby0ibccp9fhblq897140lgi-ruby-3.1.2-devdoc/share/ri CFLAGS=-O3
```

3. add any package at the end of `nativeBuildInputs` - for example `bison` which is already there
4. `nix-shell -I nixpkgs=. -p 'ruby_3_1.override { jitSupport=true; }'`

```
configure flags: --prefix=/nix/store/20dd4q00nnhgm0jq9dybay848frn7ffn-ruby-3.1.2 --enable-shared --enable-pthread --with-soname=ruby-3.1.2 --without-baseruby --disable-jit-support --disable-install-doc --without-jemalloc --without-ridir CFLAGS=-O3
```

### Expected behavior

Both builds do the same thing, turn on `jitSupport`, and don't disable `baseruby`.

### Additional context

Originally I found it, because I tried adding: `++ (op dtraceSupport libsystemtap)` to the native inputs and it kept mysteriously disabling all the other options. But it seems like any modification of the native libs at all will do it too.

Just this change is enough to trigger it:
```
diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 2bab78ecd41..c6c10c10c61 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -69,7 +69,7 @@ let
 
         outputs = [ "out" ] ++ lib.optional docSupport "devdoc";
 
-        nativeBuildInputs = [ autoreconfHook bison ]
+        nativeBuildInputs = [ autoreconfHook bison bison ]
           ++ (op docSupport groff)
           ++ op useBaseRuby baseRuby;
         buildInputs = [ autoconf ]
```

### Notify maintainers

@vrthra @manveru @marsam

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.14-100.fc36.x86_64, Fedora Linux, 36 (KDE Plasma), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(viraptor): `"home-manager-22.05.tar.gz, nixos-master, nixpkgs-22.05"`
 - nixpkgs: `/home/viraptor/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/220095
