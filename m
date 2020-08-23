From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kubernetes: certmgr.service fails on pre start because of legacy Common Name field
Date: Sun, 23 Aug 2020 10:59:22 +0000
Message-ID: <96083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96083
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm not sure if it's related to the latest go version bump (defaults now to go1.15), but it seems that the latest nixpkgs (tested on f84aae6f67c921aa942d6b506db6509215c05591) broke the Kubernetes module:

```
> sudo journalctl -u certmgr
…
Aug 23 10:52:50 nixos certmgr-pre-start[1637]: 2020/08/23 10:52:50 [ERROR] cert: failed to fetch remote CA: {"code":7400,"message":"failed POST to https://nixos:8888/api/v1/cfssl/info: Post \"https://nixos:8888/api/v1/cfssl/info\": x509: certificate relies on legacy Common Name field, use SANs or temporarily enable Common Name matching with GODEBUG=x509ignoreCN=0"}
Aug 23 10:52:50 nixos certmgr-pre-start[1637]: Failed: {"code":7400,"message":"failed POST to https://nixos:8888/api/v1/cfssl/info: Post \"https://nixos:8888/api/v1/cfssl/info\": x509: certificate relies on legacy Common Name field, use SANs or temporarily enable Common Name matching with GODEBUG=x509ignoreCN=0"}
Aug 23 10:52:50 nixos systemd[1]: certmgr.service: Control process exited, code=exited, status=1/FAILURE
Aug 23 10:52:50 nixos systemd[1]: certmgr.service: Failed with result 'exit-code'.
```

**To Reproduce**
Steps to reproduce the behavior:
1. Create a simple nixos-shell vm.nix:
```nix
{ config, pkgs, ... }:
{
  virtualisation = {
    cores = 4;
    memorySize = "2048M";
  };

  environment.systemPackages = with pkgs; [
    curl kubectl kubernetes vim
  ];

  services = {
    kubernetes = {
      roles = ["master" "node"];
      masterAddress = "nixos";
    };
  };
}
```
2. Start the shell with the latest nixpkgs:
```
> export NIX_PATH=nixpkgs=/path/to/latest/nixpkgs/repo && nixos-shell
```
3. Verify that the cluster did not bootstrap because of certmgr:
```
> sudo journalctl -u certmgr
```

**Expected behavior**
When running without the export on nixos-20.03 (currently on b83b54d0a833), then it works as intended.

**Screenshots**
None

**Additional context**
None

**Notify maintainers**

@NixOS/golang @NixOS/podman 
**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.17, NixOS, 20.03.2838.b83b54d0a83 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(sascha): `""`
 - channels(root): `"nixos-20.03.2838.b83b54d0a83, nixpkgs-unstable-20.09pre239808.ddfa2216701"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/96083
