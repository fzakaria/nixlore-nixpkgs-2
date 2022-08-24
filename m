From: "iopq" <iopq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: $HTTP_PROXY is not set when setting a proxy
Date: Wed, 24 Aug 2022 07:29:05 +0000
Message-ID: <188132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188132
X-GitHub-Login: iopq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

Certain software (e.g. Wine) expects $HTTP_PROXY to be set when using a proxy. NixOS sets $http_proxy only

### Steps To Reproduce
Steps to reproduce the behavior:
1. In configuration.nix set `networking.proxy.default = "socks5://127.0.0.1:1080/";`
2. Check that $http_proxy is set `echo $http_proxy`
3. Check that $HTTP_PROXY is NOT set `echo $HTTP_PROXY`

### Expected behavior
Wine should have internet access, but it uses $HTTP_PROXY variable instead

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.56, NixOS, 22.05 (Quokka), 22.05.2019.d9536b9b1e3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188132
