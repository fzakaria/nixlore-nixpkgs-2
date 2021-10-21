From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [discussion] VSCodium Release Number
Date: Thu, 21 Oct 2021 00:48:30 +0000
Message-ID: <142361.c948144103@nixpkgs.nixlore.dev>
In-Reply-To: <142361@nixpkgs.nixlore.dev>
References: <142361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142361#issuecomment-948144103
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-update fails if + is used, at least for the rstudio package which changed to `2021.09.0+351` format
```
nix-update rstudio
warning: unknown setting 'access-tokens'
warning: unknown setting 'experimental-features'
$ nix eval --json --impure --experimental-features nix-command --expr (
    let
      inputs = (if (builtins.hasAttr "overlays" (builtins.functionArgs (import ./.))) then { overlays = []; } else { });
    in
    with import ./. inputs;
    let
      pkg = rstudio;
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
fetch https://github.com/rstudio/rstudio/releases.atom
Update 1.4.1717 -> 2021.09.0%2B351 in /home/artturin/nixgits/my-nixpkgs/pkgs/applications/editors/rstudio/default.nix
$ nix-prefetch (import ./. (if (builtins.hasAttr "config" (builtins.functionArgs (import ./.))) then { config.checkMeta = false; overlays = []; } else { })).rstudio
warning: unknown setting 'access-tokens'
warning: unknown setting 'experimental-features'
warning: unknown setting 'access-tokens'
warning: unknown setting 'experimental-features'
The package RStudio-2021.09.0%2B351 will be fetched as follows:
> fetchFromGitHub {
>   owner = "rstudio";
>   repo = "rstudio";
>   rev = "v2021.09.0%2B351";
>   sha256 = "sha256-9c1bNsf8kJjpcZ2cMV/pPNtXQkFOntX29a1cdnXpllE=";
> }

warning: unknown setting 'access-tokens'
warning: unknown setting 'experimental-features'
error: error: builder for '/nix/store/r4a3qff5yvq344c07mk0y2f2mnbm36jd-source.drv' failed with exit code 1;
       last 8 log lines:
       >
       > trying https://github.com/rstudio/rstudio/archive/v2021.09.0%2B351.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       > 100   133  100   133    0     0    563      0 --:--:-- --:--:-- --:--:--   561
       >   0    14    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
       For full logs, run 'nix log /nix/store/r4a3qff5yvq344c07mk0y2f2mnbm36jd-source.drv'.
Traceback (most recent call last):
  File "/nix/store/270p8pg81qvz30325b35b0k67jwfq5da-nix-update-0.5.0/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/270p8pg81qvz30325b35b0k67jwfq5da-nix-update-0.5.0/lib/python3.9/site-packages/nix_update/__init__.py", line 196, in main
    package = update(options)
  File "/nix/store/270p8pg81qvz30325b35b0k67jwfq5da-nix-update-0.5.0/lib/python3.9/site-packages/nix_update/update.py", line 150, in update
    update_src_hash(opts, package.filename, package.hash)
  File "/nix/store/270p8pg81qvz30325b35b0k67jwfq5da-nix-update-0.5.0/lib/python3.9/site-packages/nix_update/update.py", line 90, in update_src_hash
    target_hash = nix_prefetch([expr])
  File "/nix/store/270p8pg81qvz30325b35b0k67jwfq5da-nix-update-0.5.0/lib/python3.9/site-packages/nix_update/update.py", line 77, in nix_prefetch
    res = run(["nix-prefetch"] + cmd, extra_env=extra_env)
  File "/nix/store/270p8pg81qvz30325b35b0k67jwfq5da-nix-update-0.5.0/lib/python3.9/site-packages/nix_update/utils.py", line 35, in run
    return subprocess.run(
  File "/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/lib/python3.9/subprocess.py", line 528, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['nix-prefetch', '(import ./. (if (builtins.hasAttr "config" (builtins.functionArgs (import ./.))) then { config.checkMeta = false; overlays = []; } else { })).rstudio']' returned non-zero exit status 1.
```
and a weird thing is that there's no `2021.09.0+351` in the github api https://api.github.com/repos/rstudio/rstudio/tags
