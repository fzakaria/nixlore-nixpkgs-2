From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Provide an update script.
Date: Sat, 31 Dec 2022 13:37:40 +0000
Message-ID: <180827.c1368216842@nixpkgs.nixlore.dev>
In-Reply-To: <180827@nixpkgs.nixlore.dev>
References: <180827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180827#issuecomment-1368216842
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I just updated the PR based on your recommandation, thanks.

Now, how can I test this locally?

I tried the following, without luck:
```shell
$ nix-update -u php                                                                                                                                                               
$ nix eval --json --impure --extra-experimental-features nix-command --expr 
let
  
  inputs = if (builtins.functionArgs (import /home/pol/Code/NixOS/nixpkgs)) ? overlays then { overlays = [ ]; } else { };
  pkg = (import /home/pol/Code/NixOS/nixpkgs inputs).php;
  sanitizePosition = x: x;
  raw_version_position = sanitizePosition (builtins.unsafeGetAttrPos "version" pkg);

  position = if pkg ? isRubyGem then
    raw_version_position
  else
    sanitizePosition (builtins.unsafeGetAttrPos "src" pkg);
in {
  name = pkg.name;
  old_version = pkg.version or (builtins.parseDrvName pkg.name).version;
  inherit raw_version_position;
  filename = position.file;
  line = position.line;
  urls = pkg.src.urls or null;
  url = pkg.src.url or null;
  rev = pkg.src.rev or null;
  hash = pkg.src.outputHash or null;
  vendor_hash = pkg.vendorHash or null;
  vendor_sha256 = pkg.vendorSha256 or null;
  cargo_deps = pkg.cargoDeps.outputHash or null;
  npm_deps = pkg.npmDeps.outputHash or null;
  tests = builtins.attrNames (pkg.passthru.tests or {});
  has_update_script = pkg.passthru.updateScript or null != null;
  src_homepage = pkg.src.meta.homepage or null;
  changelog = pkg.meta.changelog or null;
}
error: value is null while a set was expected

       at «string»:17:14:

           16|   inherit raw_version_position;
           17|   filename = position.file;
             |              ^
           18|   line = position.line;
Traceback (most recent call last):
  File "/nix/store/9ahwhc4bv9lbadi2j3p0yqqyfajpnlpa-nix-update-0.12.0/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/9ahwhc4bv9lbadi2j3p0yqqyfajpnlpa-nix-update-0.12.0/lib/python3.10/site-packages/nix_update/__init__.py", line 261, in main
    package = update(options)
  File "/nix/store/9ahwhc4bv9lbadi2j3p0yqqyfajpnlpa-nix-update-0.12.0/lib/python3.10/site-packages/nix_update/update.py", line 185, in update
    package = eval_attr(opts)
  File "/nix/store/9ahwhc4bv9lbadi2j3p0yqqyfajpnlpa-nix-update-0.12.0/lib/python3.10/site-packages/nix_update/eval.py", line 119, in eval_attr
    res = run(cmd)
  File "/nix/store/9ahwhc4bv9lbadi2j3p0yqqyfajpnlpa-nix-update-0.12.0/lib/python3.10/site-packages/nix_update/utils.py", line 36, in run
    return subprocess.run(
  File "/nix/store/al6g1zbk8li6p8mcyp0h60d08jaahf8c-python3-3.10.9/lib/python3.10/subprocess.py", line 526, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['nix', 'eval', '--json', '--impure', '--extra-experimental-features', 'nix-command', '--expr', '\nlet\n  \n  inputs = if (builtins.functionArgs (import /home/pol/Code/NixOS/nixpkgs)) ? overlays then { overlays = [ ]; } else { };\n  pkg = (import /home/pol/Code/NixOS/nixpkgs inputs).php;\n  sanitizePosition = x: x;\n  raw_version_position = sanitizePosition (builtins.unsafeGetAttrPos "version" pkg);\n\n  position = if pkg ? isRubyGem then\n    raw_version_position\n  else\n    sanitizePosition (builtins.unsafeGetAttrPos "src" pkg);\nin {\n  name = pkg.name;\n  old_version = pkg.version or (builtins.parseDrvName pkg.name).version;\n  inherit raw_version_position;\n  filename = position.file;\n  line = position.line;\n  urls = pkg.src.urls or null;\n  url = pkg.src.url or null;\n  rev = pkg.src.rev or null;\n  hash = pkg.src.outputHash or null;\n  vendor_hash = pkg.vendorHash or null;\n  vendor_sha256 = pkg.vendorSha256 or null;\n  cargo_deps = pkg.cargoDeps.outputHash or null;\n  npm_deps = pkg.npmDeps.outputHash or null;\n  tests = builtins.attrNames (pkg.passthru.tests or {});\n  has_update_script = pkg.passthru.updateScript or null != null;\n  src_homepage = pkg.src.meta.homepage or null;\n  changelog = pkg.meta.changelog or null;\n}']' returned non-zero exit status 1.
$
