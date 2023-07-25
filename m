From: "henningphan" <henningphan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python flask module crashing when passed the --debug flag
Date: Tue, 25 Jul 2023 22:01:55 +0000
Message-ID: <245450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245450
X-GitHub-Login: henningphan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When starting a python flask app in debug mode it says syntax error because it seems to parse bash code as python.

### Steps To Reproduce
Steps to reproduce the behavior:
1. change directory to an empty dir
2. Save this bash script and run it, it creates a minimal flask file, and a shell.nix, and executes it
```
#!/usr/bin/env bash
echo "==> create minimal flask app"
cat > app.py << EOF
from flask import Flask
app = Flask(__name__)

@app.route('/')
def hello_world():
    return 'Hello, World!'
EOF

echo "==> create small shell.nix"
cat > shell.nix << EOF
{ pkgs ? import <nixpkgs> {} }:
let
    my-python-packages = ps: with ps; [
    flask
    ];
    in
pkgs.mkShell {
  packages = [ (pkgs.python311.withPackages my-python-packages) ];

  inputsFrom = [];

  shellHook = ''
    export DEBUG=1
  '';
}
EOF

echo "==> run command that fails"
nix-shell --command "flask -A app run --debug"

echo "==> run command without --debug and it works"
echo 'nix-shell --command "flask -A app run"'

```
### Expected behavior
The webserver should be running and serving webpages, not crashing on a syntax error

### Screenshots
Here is a picture of me running it and flask crashing.
![image](https://github.com/NixOS/nixpkgs/assets/1679039/1de6f322-a640-4f9b-9583-f3d6ff699245)

### Additional context
Add any other context about the problem here.

### Notify maintainers
@SuperSandro2000

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.35, NixOS, 23.05 (Stoat), 23.05.1375.9790f3242da`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(henning): `"home-manager-23.05.tar.gz, nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245450
