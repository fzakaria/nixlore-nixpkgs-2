From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: github-runner impure environment
Date: Fri, 22 Apr 2022 15:30:15 +0000
Message-ID: <169812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169812
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
our `github-runner` package is failing some very basic tasks because `LD_LIBRARY_PATH` is injected into the environment

### Steps To Reproduce
Steps to reproduce the behavior:

1. deploy `github-runner` on NixOS
```nix
{
  services.github-runner.enable = true;
  services.github-runner.url = "https://github.com/ORG_NAME";
  services.github-runner.tokenFile = config.sops.secrets."github-runner/token".path;
  services.github-runner.extraPackages = with pkgs; [ config.virtualisation.docker.package ];

  virtualisation.docker.enable = true;

  systemd.services.github-runner.serviceConfig.SupplementaryGroups = [ "docker" ];
}
```
2. add this to your repo under `.github/workflows/self-hosted-runner-bug.yml`:
```yaml
name: "LD_LIBRARY_PATH issue with github-runner package"
on: [push, pull_request]
jobs:
  cargo-version:
    runs-on: self-hosted
    steps:
    - name: demonstrate cargo failing because of mismatched libc version
      run: nix run nixpkgs#cargo -- --version
```
3. push to your repo and watch the failure

### Expected behavior
A clear and concise description of what you expected to happen.

i don't want `LD_LIBRARY_PATH` from our `github-runner` package pushed down to the execution environment

### Screenshots
If applicable, add screenshots to help explain your problem.

![Screenshot_20220422_112250](https://user-images.githubusercontent.com/7755101/164745065-8f1fc144-eb21-46af-9480-9692a1d422f9.png)

### Additional context
Add any other context about the problem here.

https://github.com/NixOS/nixpkgs/blob/41929bd53f24b0758ffc33f70d3bd1ef109e4f6c/pkgs/development/tools/continuous-integration/github-runner/default.nix#L275-L279

i'm fairly certain the use of `makeWrapper` and `LD_LIBRARY_PATH` is the problem here, specifically `cargo` specifies `curl` as a `buildInput` in its derivation, but `github-runner` pushes a `LD_LIBRARY_PATH` with a different `curl` into all execution environments

shouldn't we be pushing `patchelf` instead of `makeWrapper` for [these lines](https://github.com/NixOS/nixpkgs/blob/41929bd53f24b0758ffc33f70d3bd1ef109e4f6c/pkgs/development/tools/continuous-integration/github-runner/default.nix#L285-L291)?

### Notify maintainers

ping @veehaitch @newAM

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
version of nix used on the machine running `github-runner`: 491ad20776074706da6befe0cb8334f2df23fc00

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169812
