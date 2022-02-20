From: "drestrepom" <drestrepom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CodeQl can not execute java tool
Date: Sun, 20 Feb 2022 00:08:46 +0000
Message-ID: <160981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160981
X-GitHub-Login: drestrepom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When trying to create a database, codeql can not execute a java tool binary
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. I am using the following nix-shell
```nix
let
  pkgs = import (fetchTarball ("https://github.com/NixOS/nixpkgs/archive/33b225f22b9d5569494e55aad2bd24ec2a3bca4b.tar.gz")) { };
in
pkgs.mkShell {
  buildInputs = [
    pkgs.codeql
  ];
}
```
2. `nix-shell shell.nix`
3. I try to create a database for javascript project

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.77, NixOS, 21.05pre-git (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(drestrepo): `""`
 - nixpkgs: `/nix/store/x37qq91gslh2fw1s3p94vjqlpy1irqws-nixpkgsNixos-src`
```console
[user@system:~]$ codeql database create --language=javascript --overwrite  --source-root repos/vulnerable_js_app/ javascript-database
Initializing database at /home/xxxxxxx/Documents/javascript-database.
Running build command: []
[2022-02-19 18:57:11] [ERROR] Spawned process exited abnormally (code 127; tried to run: [/nix/store/n4az7b05d28d1612d76lppjz77iylc67-codeql-2.8.0/codeql/javascript/tools/autobuild.sh])
[2022-02-19 18:57:11] [build-stderr] env: ‘/nix/store/n4az7b05d28d1612d76lppjz77iylc67-codeql-2.8.0/codeql/tools/linux64/java/bin/java’: No such file or directory
A fatal error occurred: Exit status 127 from command: [/nix/store/n4az7b05d28d1612d76lppjz77iylc67-codeql-2.8.0/codeql/javascript/tools/autobuild.sh]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160981
