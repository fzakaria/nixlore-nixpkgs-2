From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ruby on aarch64-darwin retains two versions of libobjc
Date: Fri, 07 Oct 2022 22:26:24 +0000
Message-ID: <194998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194998
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`ruby` for aarch64-darwin retains two variants of libobjc. This causes a nasty issue when using tooling such as `cocoapods`, which will lean on ruby to determine linking flags.

Ruby retains the normal `libobjc` package, as well as another version from a previous `stdenv` stage.

```
/nix/store/xprm48c6sprazy9hwwmf6g17ww4b30n8-libobjc-11.0.0/include/objc/module.modulemap:1:8: error: redefinition of module 'ObjectiveC'
module ObjectiveC [system] [extern_c] {
       ^
/nix/store/skfji9ww4c9in9r9m5258yzha9p7rdzw-libobjc-11.0.0/include/objc/module.modulemap:1:8: note: previously defined here
module ObjectiveC [system] [extern_c] {
       ^
1 error generated.
```

### Steps To Reproduce
```
[15:12:47] jon@Jonathans-Mac-mini ~/projects/nixpkgs (master)
$ nix-build -A ruby
/nix/store/imha0g6j9lsc7q8cgwv2j7ax7naglmv6-ruby-2.7.6
[15:12:53] jon@Jonathans-Mac-mini ~/projects/nixpkgs (master)
$ nix-store -q --requisites /nix/store/imha0g6j9lsc7q8cgwv2j7ax7naglmv6-ruby-2.7.6 | grep libobjc
/nix/store/2dp4vrv1fkmlyn25i2q00hgmhn6dakk9-libobjc-11.0.0
/nix/store/nds2sq14z6j3f6ky08gk4xb4asyindqw-libobjc-11.0.0

[15:15:58] jon@Jonathans-Mac-mini /nix/store/imha0g6j9lsc7q8cgwv2j7ax7naglmv6-ruby-2.7.6
$ rg /nix/store/2dp4vrv1fkmlyn25i2q00hgmhn6dakk9-libobjc-11.0.0
lib/ruby/2.7.0/arm64-darwin21/rbconfig.rb
179:  CONFIG["LDFLAGS"] = "-L. -fstack-protector-strong -L/nix/store/02w42dfjq989qy9ip4xdwvm42yaq50xb-gettext-0.21/lib -L/nix/store/y5g729x9h599l32rrpx41pbk4drps6n3-file-5.43/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ruby-2.7.6/lib -L/nix/store/hg179z25950mz9aiwfh3k10vyvy7lngs-libffi-3.4.2-dev/lib -L/nix/store/i5yns2dv712d2j89hzlwfrqx44j451na-ncurses-6.3-p20220507-dev/lib -L/nix/store/l98n7sbqwgpzpf2hmwcf7n8gici1vwrx-zlib-1.2.12-dev/lib -L/nix/store/qajy8yfql5pckmwn28fr4d8qsnjw3j45-openssl-1.1.1q-dev/lib -L/nix/store/i4va4qc91q5x54xdrz1pz6q9ijpgqid1-gdbm-1.23/lib -L/nix/store/h16ylsjsbab5xvs59blfb5cflwxhi05f-libyaml-0.2.5/lib -L/nix/store/hwrkm13gxy95p7k8s7gacirk5dx1psxc-libiconv-50/lib -L/nix/store/nds2sq14z6j3f6ky08gk4xb4asyindqw-libobjc-11.0.0/lib -L/nix/store/2dp4vrv1fkmlyn25i2q00hgmhn6dakk9-libobjc-11.0.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-clang-wrapper-11.1.0/resource-root/lib -L/nix/store/bhlcyrh0zx99d84a0pvyil82cnp4mzfh-libSystem-11.0.0/lib"
```

### Expected behavior
Only the "normal" `libobjc` is displayed.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/194998
