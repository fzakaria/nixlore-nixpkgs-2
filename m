From: "ahmedelgabri" <ahmedelgabri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yarn sets $NODE env variable to the node version from nix which breaks some usages
Date: Fri, 12 Nov 2021 14:54:44 +0000
Message-ID: <145634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145634
X-GitHub-Login: ahmedelgabri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`nixpkgs.yarn` (or `nixpkgs.nodePackages.yarn`) sets `$NODE` to a specific node version, which will it error out when used in a project that has strict engine requirements inside `package.json`

### Steps To Reproduce

I created a simple repo to be able to reproduce this issue https://github.com/ahmedelgabri/nix-yarn-issue

1. make sure to install `nixpkgs.yarn` & `nixpkgs.fnm` (or `nvm`)
2. Clone the repo
3. Run `fnm use --install-if-missing` to install the version from `.nvmrc` file
4. Validate that you get the correct version `node -v` & `which node` should point to the `node` coming from `fnm`
5. Run `yarn start`, it shouldn't run & you will get this error
```shell
error nix-yarn-issue@1.0.0: The engine "node" is incompatible with this module. Expected version ">= 16". Got "14.18.1"
error Commands cannot run with an incompatible environment.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
```
6. Run this command
```shell
yarn env | grep -E "\"(NODE|npm_node_execpath|npm_config_user_agent)\""
```
The output should look like this
```shell
"NODE": "/nix/store/d37aprv8pxqpslag1yq6n0q2q0fnpqwg-nodejs-14.18.1/bin/node",
"npm_node_execpath": "/nix/store/d37aprv8pxqpslag1yq6n0q2q0fnpqwg-nodejs-14.18.1/bin/node",
"npm_config_user_agent": "yarn/1.22.17 npm/? node/v14.18.1 darwin x64",
```
The problem is that `nix` sets the `NODE` environment variable to the `nix` node executable, which then `yarn` picks up and sets [`npm_node_execpath`](https://github.com/yarnpkg/yarn/blob/3119382885ea373d3c13d6a846de743eca8c914b/src/util/execute-lifecycle-script.js#L80) to the same value.

I tried to search the repo to find where exactly this is happening but I couldn't really find it.

Overriding `NODE` is not the solution because this doesn't affect `npm_config_user_agent` & will still error out.

So doing this doesn't work
```shell
export NODE=$(which node) yarn start
```
It will result in the same error here
```shell
error nix-yarn-issue@1.0.0: The engine "node" is incompatible with this module. Expected version ">= 16". Got "14.18.1"
error Commands cannot run with an incompatible environment.
info Visit https://yarnpkg.com/en/docs/cli/run for documentation about this command.
```
because the output looks like this
```shell
"NODE": "/Users/ahmed/.fnm/node-versions/v16.13.0/installation/bin/node",
"npm_node_execpath": "/Users/ahmed/.fnm/node-versions/v16.13.0/installation/bin/node",
"npm_config_user_agent": "yarn/1.22.17 npm/? node/v14.18.1 darwin x64", # this is not correct still
```
This problem doesn't happen if `yarn` is installed using `homebrew` or directly `curl -o- -L https://yarnpkg.com/install.sh | bash`.

This is the result when using `yarn` which is installed using `homebrew`
```shell
"NODE": "/Users/ahmed/.fnm/node-versions/v16.13.0/installation/bin/node",
"npm_node_execpath": "/Users/ahmed/.fnm/node-versions/v16.13.0/installation/bin/node",
"npm_config_user_agent": "yarn/1.22.17 npm/? node/v16.13.0 darwin x64",
```
### Expected behavior

That `yarn` works correctly & switch `NODE`, `npm_node_execpath` & `npm_config_user_agent` when the node version is changed.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@DamienCassou (_sorry if you are not the maintainer but I couldn't mention anyone from the [maintainer list](https://github.com/NixOS/nixpkgs/blob/c5ed8beb478a8ca035f033f659b60c89500a3034/pkgs/development/tools/yarn/default.nix#L27)_)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.1.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.4pre20210326_dd77f71`
 - channels(ahmed): `"darwin, nixpkgs-21.05pre286546.2cca79be09c"`
 - nixpkgs: `/nix/store/vpgzs19895khmlgjryi4y9w7cd2br1m5-source`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/145634
