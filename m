From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3Packages.testpath: embeds .exe executables
Date: Tue, 28 Mar 2023 14:27:36 +0000
Message-ID: <223583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223583
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building this package twice does not produce the bit-by-bit identical result each time, making it harder to detect CI breaches. You can read more about this at https://reproducible-builds.org/ .

Fixing bit-by-bit reproducibility also has additional advantages, such as avoiding hard-to-reproduce bugs, making content-addressed storage more effective and reducing rebuilds in such systems.

### Steps To Reproduce
```
nix-build '<nixpkgs>' -A python3Packages.testpath --check --keep-failed
```
You can use `diffoscope` to analyze the differences in the output of the two builds.

To view the build log of the build that produced the artifact in the binary cache:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A python3Packages.testpath)
```
### Additional context

https://github.com/jupyter/testpath/blob/master/testpath/commands.py#L128 suggests these executables are only used on Windows, so perhaps we should just strip them out of the package when on unix architectures?

/cc @austinbutler @costrouc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223583
