From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CUPS web interface hangs at 'add printer' 4/5 step
Date: Wed, 14 Jul 2021 20:49:14 +0000
Message-ID: <130225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130225
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.
CUPS hangs when adding a printer in the 4/5 step when a user-provided PPD is attached and then submitted (the HTTP request hangs, e.g. no response gets sent)

**To Reproduce**
Steps to reproduce the behavior:
1. go to 'Manage Printers' -> 'Add Printer'
2. (specific to my use case) select the appsocket protocol (this may not be necessary to hit the bug)
2. fill out the next pages with random information. it doesn't matter if the printer is to-be-shared on the network.
3. arrive at step 4/5, select a locally saved PPD file, fill out the rest of the form, submit it.
4. the next page isn't shown, instead the browser and the cups webserver hang at the response part.

**Expected behavior**
the HTTP request/response should terminate, at least with an error message, or even better, succeed.

**Screenshots**

**Additional context**
I temporarily fixed it for myself by copying the appropriate `printers.conf` file from another working machine (Gentoo).

**Notify maintainers**
@matthewbauer

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.47, NixOS, 21.11.20210713.c149772 (Porcupine)` (c149772546705bdc12aba0a141f27dc3cb11bd4d)

(I'm currently running a garbage collection, so `nix-info -m` doesn't terminate)

Maintainer information:
```yaml
attribute:
  - cups
module:
  - services.printing
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/130225
