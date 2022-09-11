From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch: fix prefetching when using the hash key
Date: Sun, 11 Sep 2022 04:50:13 +0000
Message-ID: <190735.c1242885832@nixpkgs.nixlore.dev>
In-Reply-To: <190735@nixpkgs.nixlore.dev>
References: <190735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190735#issuecomment-1242885832
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous one is fixed but found another:
```
❯ nix-update less --version 600
$ nix eval --json --impure --extra-experimental-features nix-command --expr (
    let
      inputs = (if (builtins.hasAttr "overlays" (builtins.functionArgs (import ./.))) then { overlays = []; } else { });
    in
    with import ./. inputs;
    let
      pkg = less;
      raw_version_position = builtins.unsafeGetAttrPos "version" pkg;

      position = if pkg ? isRubyGem then
        raw_version_position
      else
        builtins.unsafeGetAttrPos "src" pkg;
    in {
      name = pkg.name;
      old_version = (builtins.parseDrvName pkg.name).version;
      inherit raw_version_position;
      filename = position.file;
      line = position.line;
      urls = pkg.src.urls or null;
      url = pkg.src.url or null;
      rev = pkg.src.url.rev or null;
      hash = pkg.src.outputHash or null;
      mod_sha256 = pkg.modSha256 or null;
      vendor_sha256 = pkg.vendorSha256 or null;
      cargo_sha256 = pkg.cargoHash or pkg.cargoSha256 or null;
      tests = builtins.attrNames (pkg.passthru.tests or {});
    })
Update 608 -> 600 in /Users/zowoq/src/nixpkgs/pkgs/tools/misc/less/default.nix
$ nix-prefetch (import ./. (if (builtins.hasAttr "config" (builtins.functionArgs (import ./.))) then { config.checkMeta = false; overlays = []; } else { })).less
error: hash '02f2d9d6hyf03va28ip620gjc6rf4aikmdyk47h7frqj18pbx6m6' does not include a type, nor is the type otherwise known from context
(use '--show-trace' to show detailed location information)
Traceback (most recent call last):
  File "/nix/store/7lbpx9pf4hxvxbib88g99dqc9yhm7khw-nix-update-0.6.0/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/7lbpx9pf4hxvxbib88g99dqc9yhm7khw-nix-update-0.6.0/lib/python3.10/site-packages/nix_update/__init__.py", line 224, in main
    package = update(options)
  File "/nix/store/7lbpx9pf4hxvxbib88g99dqc9yhm7khw-nix-update-0.6.0/lib/python3.10/site-packages/nix_update/update.py", line 149, in update
    update_src_hash(opts, package.filename, package.hash)
  File "/nix/store/7lbpx9pf4hxvxbib88g99dqc9yhm7khw-nix-update-0.6.0/lib/python3.10/site-packages/nix_update/update.py", line 90, in update_src_hash
    target_hash = nix_prefetch([expr])
  File "/nix/store/7lbpx9pf4hxvxbib88g99dqc9yhm7khw-nix-update-0.6.0/lib/python3.10/site-packages/nix_update/update.py", line 77, in nix_prefetch
    res = run(["nix-prefetch"] + cmd, extra_env=extra_env)
  File "/nix/store/7lbpx9pf4hxvxbib88g99dqc9yhm7khw-nix-update-0.6.0/lib/python3.10/site-packages/nix_update/utils.py", line 35, in run
    return subprocess.run(
  File "/nix/store/c4i6xn02gfljkh7n84f0qm2nbk3a5bd7-python3-3.10.6/lib/python3.10/subprocess.py", line 524, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['nix-prefetch', '(import ./. (if (builtins.hasAttr "config" (builtins.functionArgs (import ./.))) then { config.checkMeta = false; overlays = []; } else { })).less']' returned non-zero exit status 1.
```
