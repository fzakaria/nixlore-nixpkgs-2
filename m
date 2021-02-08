From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] [staging] perlPackages: bulk update
Date: Mon, 08 Feb 2021 11:36:15 +0000
Message-ID: <112386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112386
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Update Perl modules from CPAN

- [X] Builds on linux x64
- [ ] Builds on darwin x64
- [ ] Review dependencies / changelogs
- [ ] Test against perl 5.32.1 #110654
- [ ] Consider `doCheck=true;` on: `PerlMagick`, ...
  
Not bumped:
- `Future::AsyncAwait` was separately bumped by #112630
- `HTTP::Daemon` #110908, due to impact on cross compiling NixOS (underlying Module::Build issue) #112173 #66741 #106759
- `Gtk3` due to dependency `perlPackages.GlibObjectIntrospection` being marked as broken
- `ExtUtils::CBuilder` since it is in core, and defined twice in perl-packages.nix TODO (0.280235 fixes compilation on darwin with XCode 12, perl 5.32.1 has [0.280234](https://github.com/Perl/perl5/tree/v5.32.1/dist/ExtUtils-CBuilder))
- ~JavaScript::Minifier::XS https://github.com/bleargh45/JavaScript-Minifier-XS/issues/7~

After:
- [ ] Add [nix-update-cpan](https://github.com/stigtsp/nix-update-cpan) to `maintainers/scripts`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/112386
base-commit: 29db328a086855673504a50e58c1d95f7fe2ea32
