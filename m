From: "dbaynard" <dbaynard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: vimPlugins.haskell-tools-nvim
Date: Sat, 03 Jun 2023 03:26:55 +0000
Message-ID: <235660.c1574605660@nixpkgs.nixlore.dev>
In-Reply-To: <235660@nixpkgs.nixlore.dev>
References: <235660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235660#issuecomment-1574605660
X-GitHub-Login: dbaynard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no `env-vars` directory (this is indeed the problem, no?). There's only the `.attrs.json`, `.attrs.sh` and `.sandbox.sb` files.

The `.attrs.sh` file
```bash
declare LUAROCKS_CONFIG='$PWD/luarocks-config.lua'
declare __darwinAllowLocalNetworking=
declare -a __impureHostDeps=('/bin/sh' '/usr/lib/libSystem.B.dylib' '/usr/lib/system/libunc.dylib' '/dev/zero' '/dev/random' '/dev/urandom' '/bin/sh' )
declare -a __propagatedImpureHostDeps=()
declare -a __propagatedSandboxProfile=('' )
declare __sandboxProfile=''
declare -a buildInputs=('/nix/store/2wns4045gdcm3dfqifwmj4n3h0jppbkv-luarocks-3.9.1' )
declare buildPhase='runHook preBuild

nix_debug "Using LUAROCKS_CONFIG=$LUAROCKS_CONFIG"

LUAROCKS_EXTRA_ARGS=""
if (( ${NIX_DEBUG:-0} >= 1 )); then
    LUAROCKS_EXTRA_ARGS=" --verbose"
fi

runHook postBuild
'
declare builder='/nix/store/985gqjra883pqbmpyp0b47j67ikccmq8-bash-5.2-p15/bin/bash'
declare checkPhase='runHook preCheck
luarocks test
runHook postCheck
'
declare -a cmakeFlags=()
declare -a configureFlags=()
declare configurePhase='runHook preConfigure

cat > luarocks-config.lua <<EOF
external_deps_dirs = {
  "/nix/store/shljxqzqgcigsl6x60wkhizh8dngpp84-wrap-lua-hook",
  "/nix/store/2wns4045gdcm3dfqifwmj4n3h0jppbkv-luarocks-3.9.1",
  "/nix/store/ww6iyx9jxrzfx8szihvbdp8dkyc5zax2-luarocks-move-rock",
  "/nix/store/yarfb5ycr0g5c9ipdxb3sr0hx5mw9ig3-vim-command-check-hook",
  "/nix/store/qv4s895rycc37i176fzanb7npxsj1889-vim-gen-doc-hook",
  "/nix/store/bv5acird31ybvcssr7xvaim7krc96y33-neovim-require-check-hook",
  "/nix/store/262bzzvs1dy7l45jv7xfxh6wlppdz85q-lua-5.1.5"
}
local_cache = ""
rocks_subdir = "haskell-tools.nvim-2023-05-29-rocks"
rocks_trees = {
  {
    ["name"] = "current",
    ["rocks_dir"] = "current",
    ["root"] = "/nix/store/xbrbvf4acs4cbc4bjc4539c4yifwzm1y-lua5.1-haskell-tools.nvim-2023-05-29"
  },
  {
    ["name"] = "dep-0",
    ["rocks_dir"] = "/nix/store/ziny7q77n77g5nqxqby9pmnhxv6p2z9w-lua5.1-plenary.nvim-scm-1/plenary.nvim-scm-1-rocks",
    ["root"] = "/nix/store/ziny7q77n77g5nqxqby9pmnhxv6p2z9w-lua5.1-plenary.nvim-scm-1"
  },
  {
    ["name"] = "dep-1",
    ["rocks_dir"] = "/nix/store/g4yib91fhal6wkddiqyvnccirayq7k4k-lua5.1-luassert-1.9.0-1/luassert-1.9.0-1-rocks",
    ["root"] = "/nix/store/g4yib91fhal6wkddiqyvnccirayq7k4k-lua5.1-luassert-1.9.0-1"
  },
  {
    ["name"] = "dep-2",
    ["rocks_dir"] = "/nix/store/ag9hwj80kxy65s02rdzap2zald4xvijs-lua5.1-say-scm-1/say-scm-1-rocks",
    ["root"] = "/nix/store/ag9hwj80kxy65s02rdzap2zald4xvijs-lua5.1-say-scm-1"
  }
}
variables = {}

-- to create a flat hierarchy
lua_modules_path = "lua"


EOF
export LUAROCKS_CONFIG="$PWD/luarocks-config.lua";
cat "$LUAROCKS_CONFIG"
rockspecFilename="./haskell-tools.nvim-1.9.1-1.rockspec"
# prevents the following type of error:
# Inconsistency between rockspec filename (42fm1b3d7iv6fcbhgm9674as3jh6y2sh-luv-1.22.0-1.rockspec) and its contents (luv-1.22.0-1.rockspec)
rockspecFilename="$TMP/$(stripHash /nix/store/sjmb0lhxg3fylm9320jbfqc8lrzp4yxf-haskell-tools.nvim-1.9.1-1.rockspec)"
cp /nix/store/sjmb0lhxg3fylm9320jbfqc8lrzp4yxf-haskell-tools.nvim-1.9.1-1.rockspec "$rockspecFilename"
runHook postConfigure
'
declare -a depsBuildBuild=()
declare -a depsBuildBuildPropagated=()
declare -a depsBuildTarget=()
declare -a depsBuildTargetPropagated=()
declare -a depsHostHost=()
declare -a depsHostHostPropagated=()
declare -a depsTargetTarget=()
declare -a depsTargetTargetPropagated=()
declare disabled=
declare doCheck=
declare doInstallCheck=
declare -A env=(['LUAROCKS_CONFIG']='$PWD/luarocks-config.lua' )
declare -a externalDeps=()
declare extraConfig='-- to create a flat hierarchy
lua_modules_path = "lua"
'
declare -A extraVariables=()
declare -a forceShare=('man' 'info' )
declare generatedRockspecFilename='./haskell-tools.nvim-1.9.1-1.rockspec'
declare installPhase='runHook preInstall

# work around failing luarocks test for Write access
mkdir -p $out

# luarocks make assumes sources are available in cwd
# After the build is complete, it also installs the rock.
# If no argument is given, it looks for a rockspec in the current directory
# but some packages have several rockspecs in their source directory so
# we force the use of the upper level since it is
# the sole rockspec in that folder
# maybe we could reestablish dependency checking via passing --rock-trees

nix_debug "ROCKSPEC $rockspecFilename"
luarocks $LUAROCKS_EXTRA_ARGS make --deps-mode=all --tree=$out ${rockspecFilename}

runHook postInstall
'
declare knownRockspec='/nix/store/sjmb0lhxg3fylm9320jbfqc8lrzp4yxf-haskell-tools.nvim-1.9.1-1.rockspec'
declare luarocks_content='external_deps_dirs = {
  "/nix/store/shljxqzqgcigsl6x60wkhizh8dngpp84-wrap-lua-hook",
  "/nix/store/2wns4045gdcm3dfqifwmj4n3h0jppbkv-luarocks-3.9.1",
  "/nix/store/ww6iyx9jxrzfx8szihvbdp8dkyc5zax2-luarocks-move-rock",
  "/nix/store/yarfb5ycr0g5c9ipdxb3sr0hx5mw9ig3-vim-command-check-hook",
  "/nix/store/qv4s895rycc37i176fzanb7npxsj1889-vim-gen-doc-hook",
  "/nix/store/bv5acird31ybvcssr7xvaim7krc96y33-neovim-require-check-hook",
  "/nix/store/262bzzvs1dy7l45jv7xfxh6wlppdz85q-lua-5.1.5"
}
local_cache = ""
rocks_subdir = "haskell-tools.nvim-2023-05-29-rocks"
rocks_trees = {
  {
    ["name"] = "current",
    ["rocks_dir"] = "current",
    ["root"] = "/nix/store/xbrbvf4acs4cbc4bjc4539c4yifwzm1y-lua5.1-haskell-tools.nvim-2023-05-29"
  },
  {
    ["name"] = "dep-0",
    ["rocks_dir"] = "/nix/store/ziny7q77n77g5nqxqby9pmnhxv6p2z9w-lua5.1-plenary.nvim-scm-1/plenary.nvim-scm-1-rocks",
    ["root"] = "/nix/store/ziny7q77n77g5nqxqby9pmnhxv6p2z9w-lua5.1-plenary.nvim-scm-1"
  },
  {
    ["name"] = "dep-1",
    ["rocks_dir"] = "/nix/store/g4yib91fhal6wkddiqyvnccirayq7k4k-lua5.1-luassert-1.9.0-1/luassert-1.9.0-1-rocks",
    ["root"] = "/nix/store/g4yib91fhal6wkddiqyvnccirayq7k4k-lua5.1-luassert-1.9.0-1"
  },
  {
    ["name"] = "dep-2",
    ["rocks_dir"] = "/nix/store/ag9hwj80kxy65s02rdzap2zald4xvijs-lua5.1-say-scm-1/say-scm-1-rocks",
    ["root"] = "/nix/store/ag9hwj80kxy65s02rdzap2zald4xvijs-lua5.1-say-scm-1"
  }
}
variables = {}

-- to create a flat hierarchy
lua_modules_path = "lua"

'
declare -a mesonFlags=()
declare name='lua5.1-haskell-tools.nvim-2023-05-29'
declare -a nativeBuildInputs=('/nix/store/shljxqzqgcigsl6x60wkhizh8dngpp84-wrap-lua-hook' '/nix/store/2wns4045gdcm3dfqifwmj4n3h0jppbkv-luarocks-3.9.1' '/nix/store/ww6iyx9jxrzfx8szihvbdp8dkyc5zax2-luarocks-move-rock' '/nix/store/yarfb5ycr0g5c9ipdxb3sr0hx5mw9ig3-vim-command-check-hook' '/nix/store/qv4s895rycc37i176fzanb7npxsj1889-vim-gen-doc-hook' '/nix/store/bv5acird31ybvcssr7xvaim7krc96y33-neovim-require-check-hook' )
declare -A outputs=(['out']='/nix/store/xbrbvf4acs4cbc4bjc4539c4yifwzm1y-lua5.1-haskell-tools.nvim-2023-05-29' )
declare -a patches=()
declare pname='haskell-tools.nvim'
declare postFixup='wrapLuaPrograms
'
declare -a propagatedBuildInputs=('/nix/store/262bzzvs1dy7l45jv7xfxh6wlppdz85q-lua-5.1.5' '/nix/store/ziny7q77n77g5nqxqby9pmnhxv6p2z9w-lua5.1-plenary.nvim-scm-1' '/nix/store/262bzzvs1dy7l45jv7xfxh6wlppdz85q-lua-5.1.5' )
declare -a propagatedNativeBuildInputs=()
declare rocksSubdir='haskell-tools.nvim-2023-05-29-rocks'
declare rockspecVersion='1.9.1-1'
declare shellHook='runHook preShell
export LUAROCKS_CONFIG="$PWD/luarocks-config.lua";
runHook postShell
'
declare src='/nix/store/12ik9jid7yprmw65gwsf41ap0g59k8w3-source'
declare stdenv='/nix/store/20bsn3s602zqapvd0m9rhdjbgbjs1wil-stdenv-darwin'
declare strictDeps=
declare system='aarch64-darwin'
declare version='2023-05-29'
```
