From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: how to use the nix node SDK for pulumi ?
Date: Tue, 28 Feb 2023 14:35:00 +0000
Message-ID: <218815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218815
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I already posted about this issue but not in a proper ticket; this is a follow up of
- https://github.com/NixOS/nixpkgs/pull/202462#issuecomment-1439921395
- https://github.com/pulumi/pulumi/issues/12297

I  am trying to use the nodejs pulumi SDK:
```
pulumi -C pulumi/runners -s ci-runners-dev up -yrf -v6 --logtostderr
I0228 01:36:54.859545 3914352 util.go:604] errors detecting git metadata: 2 errors occurred:
	* detecting Git remote URL: could not read origin information: remote not found
	* getting repository HEAD: reference not found

I0224 15:23:37.503806 2864075 plugins.go:1578] GetPluginPath(language, nodejs, <nil>): found on $PATH /nix/store/lqd0abx64b2q9qqmgzk784iq0xgmxali-pulumi-language-nodejs-3.54.0/bin/pulumi-language-nodejs
I0224 15:23:37.544506 2864075 plugins.go:1578] GetPluginPath(language, nodejs, <nil>): found on $PATH /nix/store/lqd0abx64b2q9qqmgzk784iq0xgmxali-pulumi-language-nodejs-3.54.0/bin/pulumi-language-nodejs
I0224 15:23:37.544946 2864075 plugins.go:1633] GetPluginPath(resource, aws, 5.27.0): enabling new plugin behavior
I0224 15:23:37.544983 2864075 plugins.go:1678] GetPluginPath(resource, aws, 5.27.0): found in cache at /home/teto/.pulumi/plugins/resource-aws-v5.27.0/pulumi-resource-aws
I0224 15:23:37.545437 2864075 plugins.go:1633] GetPluginPath(resource, aws, 5.27.0): enabling new plugin behavior
I0224 15:23:37.545485 2864075 plugins.go:1678] GetPluginPath(resource, aws, 5.27.0): found in cache at /home/teto/.pulumi/plugins/resource-aws-v5.27.0/pulumi-resource-aws
I0224 15:23:37.639727 2864075 step_executor.go:389] StepExecutor worker(-2): worker coming online
I0224 15:23:37.640068 2864075 step_executor.go:389] StepExecutor worker(-2): worker waiting for incoming chains
I0224 15:23:37.640089 2864075 step_executor.go:389] StepExecutor worker(-2): worker received chain for execution
I0224 15:23:37.640117 2864075 step_executor.go:389] StepExecutor worker(-2): worker waiting for incoming chains
I0224 15:23:37.640206 2864075 step_executor.go:389] StepExecutor worker(0): launching oneshot worker
I0224 15:23:37.640272 2864075 step_executor.go:389] StepExecutor worker(0): applying step refresh on urn:pulumi:ci-runners-dev::ci-runners::pulumi:pulumi:Stack::ci-runners-ci-runners-dev (preview false)
I0224 15:23:37.640344 2864075 step_executor.go:389] StepExecutor worker(-2): worker received chain for execution
I0224 15:23:37.640354 2864075 step_executor.go:389] StepExecutor worker(-2): worker waiting for incoming chains
I0224 15:23:37.640365 2864075 step_executor.go:389] StepExecutor worker(-2): worker received chain for execution
I0224 15:23:37.640370 2864075 step_executor.go:389] StepExecutor worker(-2): worker waiting for incoming chains
I0224 15:23:37.640392 2864075 step_executor.go:389] StepExecutor worker(2): launching oneshot worker
I0224 15:23:37.640573 2864075 step_executor.go:389] StepExecutor worker(2): applying step refresh on urn:pulumi:ci-runners-dev::ci-runners::aws:ec2/keyPair:KeyPair::runner-keypair (preview false)
I0224 15:23:37.640619 2864075 step_executor.go:389] StepExecutor worker(-1): StepExecutor.waitForCompletion(): waiting for worker threads to exit
I0224 15:23:37.640624 2864075 step_executor.go:389] StepExecutor worker(-2): worker received nil chain, exiting
I0224 15:23:37.640629 2864075 step_executor.go:389] StepExecutor worker(1): launching oneshot worker
I0224 15:23:37.640666 2864075 step_executor.go:389] StepExecutor worker(1): applying step refresh on urn:pulumi:ci-runners-dev::ci-runners::pulumi:providers:aws::default_5_27_0 (preview false)

```
### Steps to reproduce

Create a nix shell with these 3 packages:
```
                pkgs.pulumi # pulumi helps provisioning EC2 machines
                pkgs.nodejs # needed for pulumi
                pkgs.pulumiPackages.pulumi-language-nodejs
```
It's in a nixos environment so I dont expect anyone to try contribute, steps for nix users are available at https://github.com/NixOS/nixpkgs/pull/202462#issuecomment-1439996162 . Any command, including pulumi up should trigger the issue.

### Output of `pulumi about`
```
CLI          
Version      3.54.0
Go Version   go1.19.5
Go Compiler  gc

Host     
OS       nixos
Version  23.05 (Stoat)
Arch     x86_64

Backend        
redacted
```
### Additional context

I think the issue might be close to this one: https://github.com/pulumi/pulumi/issues/9128 aka pulumi can't parse the version ?!
what is weird is that some seem to have it working https://github.com/NixOS/nixpkgs/pull/202462#issuecomment-1439996162

If someone tells me how pulumi tries to retreive the version I can probably submit a patch

The SDK nixpkgs package contains these executables:
```
$ ls /nix/store/lqd0abx64b2q9qqmgzk784iq0xgmxali-pulumi-language-nodejs-3.54.0/bin/
pulumi-analyzer-policy  pulumi-language-nodejs  pulumi-resource-pulumi-nodejs
```
and it seems like we use the notion of dynamic provider https://www.pulumi.com/docs/intro/concepts/resources/dynamic-providers/ while the node SDK should be native IMO ?
```
cat /nix/store/lqd0abx64b2q9qqmgzk784iq0xgmxali-pulumi-language-nodejs-3.54.0/bin/pulumi-resource-pulumi-nodejs
#!/bin/sh
PULUMI_DYNAMIC_PROVIDER_SCRIPT_PATH=$(node -e "console.log(require.resolve('@pulumi/pulumi/cmd/dynamic-provider'))")
if [ ! -z "$PULUMI_DYNAMIC_PROVIDER_SCRIPT_PATH" ]; then
    node "$PULUMI_DYNAMIC_PROVIDER_SCRIPT_PATH" $@
fi
```
### Notify maintainers

cc @scotttrinh

### Metadata
recent unstable

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218815
