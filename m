From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch: fix prefetching when using the hash key
Date: Sun, 11 Sep 2022 03:09:35 +0000
Message-ID: <190735.c1242875275@nixpkgs.nixlore.dev>
In-Reply-To: <190735@nixpkgs.nixlore.dev>
References: <190735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190735#issuecomment-1242875275
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix-update gdu
$ nix eval --json --impure --extra-experimental-features nix-command --expr (
    let
      inputs = (if (builtins.hasAttr "overlays" (builtins.functionArgs (import ./.))) then { overlays = []; } else { });
    in
    with import ./. inputs;
    let
      pkg = gdu;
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
fetch https://github.com/dundee/gdu/releases.atom
Update 5.16.0 -> 5.17.0 in /Users/zowoq/src/nixpkgs/pkgs/tools/system/gdu/default.nix
$ nix-prefetch (import ./. (if (builtins.hasAttr "config" (builtins.functionArgs (import ./.))) then { config.checkMeta = false; overlays = []; } else { })).gdu
The package gdu-5.17.0 will be fetched as follows:
> fetchFromGitHub {
>   hash = "sha256-e2fZJ1HRoi2uMyCWgjPIXs6Q6neg8XEqtC8YcUev+60=";
>   owner = "dundee";
>   repo = "gdu";
>   rev = "v5.17.0";
> }

$ nix-prefetch { sha256 }: (import ./. (if (builtins.hasAttr "config" (builtins.functionArgs (import ./.))) then { config.checkMeta = false; overlays = []; } else { })).gdu.go-modules.overrideAttrs (_: { vendorSha256 = sha256; })
error: anonymous function at (string):5:140 called without required argument 'sha256'

       at /nix/store/awg2xzkv7j8brs1r6ibvgzj7wlj75b5b-nix-prefetch-0.4.1/lib/nix-prefetch/prefetcher.nix:77:21:

           76|       else throw "The --fetchurl option does not work with builtin fetchers.";
           77|     in f // { drv = f f.args; };
             |                     ^
           78|
(use '--show-trace' to show detailed location information)
Traceback (most recent call last):
  File "/nix/store/kyl3xafs680n3s590lcbg8d04sp1b8g6-nix-update-0.6.0/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/kyl3xafs680n3s590lcbg8d04sp1b8g6-nix-update-0.6.0/lib/python3.10/site-packages/nix_update/__init__.py", line 224, in main
    package = update(options)
  File "/nix/store/kyl3xafs680n3s590lcbg8d04sp1b8g6-nix-update-0.6.0/lib/python3.10/site-packages/nix_update/update.py", line 154, in update
    update_go_vendor_hash(opts, package.filename, package.vendor_sha256)
  File "/nix/store/kyl3xafs680n3s590lcbg8d04sp1b8g6-nix-update-0.6.0/lib/python3.10/site-packages/nix_update/update.py", line 102, in update_go_vendor_hash
    target_hash = nix_prefetch([expr])
  File "/nix/store/kyl3xafs680n3s590lcbg8d04sp1b8g6-nix-update-0.6.0/lib/python3.10/site-packages/nix_update/update.py", line 77, in nix_prefetch
    res = run(["nix-prefetch"] + cmd, extra_env=extra_env)
  File "/nix/store/kyl3xafs680n3s590lcbg8d04sp1b8g6-nix-update-0.6.0/lib/python3.10/site-packages/nix_update/utils.py", line 35, in run
    return subprocess.run(
  File "/nix/store/c4i6xn02gfljkh7n84f0qm2nbk3a5bd7-python3-3.10.6/lib/python3.10/subprocess.py", line 524, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['nix-prefetch', '{ sha256 }: (import ./. (if (builtins.hasAttr "config" (builtins.functionArgs (import ./.))) then { config.checkMeta = false; overlays = []; } else { })).gdu.go-modules.overrideAttrs (_: { vendorSha256 = sha256; })']' returned non-zero exit status 1.
```
