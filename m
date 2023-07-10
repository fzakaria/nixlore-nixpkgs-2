From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencv4: can't enable dnn_superres even enabling all flags
Date: Mon, 10 Jul 2023 01:35:04 +0000
Message-ID: <242561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242561
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1.
```
opencv4.override {
    enableUnfree    = true;
    enableIpp       = true;
    enablePython    = true;
    enableGtk2      = true;
    enableGtk3      = true;
    enableVtk       = true;
    enableFfmpeg    = true;
    enableGStreamer = true;
    enableTesseract = true;
    enableTbb       = true;
    enableOvis      = true;
    enableGPhoto2   = true;
    enableDC1394    = true;
  }
```
2. nix-shell it
3.
```console
python3
from cv2 import dnn_superres
Cannot import dnn_superres from cv2
```
### Expected behavior
Even enabling all optional flags I can't enable dnn_superres with CUDA support

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@basvandijk

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.34, NixOS, 23.11 (Tapir), 23.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/store/p57nnwjhfvmsn75y9l6hn00pl2xv7ivm-source`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/242561
