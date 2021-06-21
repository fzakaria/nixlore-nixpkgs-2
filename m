From: "milibopp" <milibopp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Python environments miss packages on WSL
Date: Mon, 21 Jun 2021 08:27:07 +0000
Message-ID: <127644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127644
X-GitHub-Login: milibopp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When creating a Python environment with packages on WSL, the Python interpreter and any binaries shipped with it do not contain the specified packages.

**To Reproduce**
1. Install Nix on WSL.
2. Run the following command `nix-shell --run 'python -c "import numpy"' -p "python3.withPackages (p: with p; [numpy])"`
3. Observe how numpy fails to import.

**Expected behavior**
The python executable should have the numpy package in its path and succeed importing it.

**Screenshots**
Here is an example bash session with some debugging info:
```bash
$ uname -a
Linux DESKTOP-XXXXXXX 5.4.72-microsoft-standard-WSL2 #1 SMP Wed Oct 28 23:40:43 UTC 2020 x86_64 GNU/Linux

$ nix --version
nix (Nix) 2.4pre20210429_d15a196

$ nix-shell --run 'python -c "import numpy"' -p "python3.withPackages (p: with p; [numpy])"
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'numpy'

$ nix-shell --run 'python -c "import sys; list(map(print, sys.path))"' -p "python3.withPackages (p: with p; [numpy])"
/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/lib/python38.zip
/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/lib/python3.8
/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/lib/python3.8/lib-dynload
/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/lib/python3.8/site-packages
/nix/store/xh9d0xm9japx14ddhknqhlg0vqhlngpd-python3-3.8.9-env/lib/python3.8/site-packages

$ ls /nix/store/xh9d0xm9japx14ddhknqhlg0vqhlngpd-python3-3.8.9-env/
bin
```
**Notify maintainers**
*need to check*

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/127644
