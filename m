From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTests.signal-desktop is failing on master
Date: Thu, 14 Jul 2022 10:46:52 +0000
Message-ID: <181463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181463
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The nixos test for signal-desktop [has been failing for a week](https://hydra.nixos.org/build/183151865) with the following error
```
Exception: command `su - alice -c 'sqlite3 ~/.config/Signal/sql/db.sqlite .databases'` unexpectedly succeeded
```
According to a comment in the source code, trying to access the encrypted signal database with `sqlite` should fail, because only `SQLCipher` should be able to read it:
https://github.com/NixOS/nixpkgs/blob/294bba4d99d2909b5f8bdeeb6bcb0436279333a9/nixos/tests/signal-desktop.nix#L61-L64

### Steps To Reproduce
Steps to reproduce the behavior:
1. run `nix build .#nixosTests.signal-desktop` on master


### Additional context
The [change set](https://hydra.nixos.org/api/scmdiff?rev2=b39924fc7764c08ae3b51beef9a3518c414cdb7d&branch=&rev1=a5c867d9fe9e4380452628e8f171c26b69fa9d3d&type=git&uri=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs.git) between the last succeeding and the first failing build:
- doesn't include changes to `signal-desktop`
- does include a version bump of `sqlite`

So the issue might be caused by some changes to `sqlite`.
 
### Notify maintainers
@flokli @primeos

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181463
