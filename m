From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitlab-runner docker executor broken since golang 1.20.6
Date: Tue, 25 Jul 2023 11:06:25 +0000
Message-ID: <245365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245365
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A new release in golang 1.20.6 (https://github.com/golang/go/issues/60374, https://github.com/NixOS/nixpkgs/pull/242949) fixed the validation of Host headers ([CVE-2023-29406](https://nvd.nist.gov/vuln/detail/CVE-2023-29406)). Unfortunately, the validation will now fail if the contents of the Host Header is a unix socket addess (as mentioned in https://github.com/golang/go/issues/61431 and https://github.com/moby/moby/issues/45935).

### Screenshots
Example CI run:
```
Running with gitlab-runner 16.1.0 (v16.1.0)
[...]
Preparing the "docker" executor
Using Docker executor with image alpine ...
Pulling docker image alpine ...
Using docker image [...]
Preparing environment
ERROR: Job failed (system failure): prepare environment: http: invalid Host header (exec.go:71:0s). Check https://docs.gitlab.com/runner/shells/index.html#shell-profile-loading for more information
```
### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.3, NixOS, 23.05 (Stoat), 23.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - nixpkgs: `/etc/src/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245365
