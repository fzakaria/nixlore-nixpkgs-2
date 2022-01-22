From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Noto-fonts-cjk variable font doesn't work in gedit
Date: Sat, 22 Jan 2022 03:54:53 +0000
Message-ID: <156131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156131
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The variable font build of Noto CJK was displaying tofus on some GTK apps such as gedit. #156080 fixed this in the short term by using the non-variable fonts, but the variable fonts are smaller/better and it would be better to track down why gedit isn't rendering correctly.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Revert #156080 (88ef0666443aea0f9088a18056f923240fd1424f) if you have it
2. Cherry-pick https://github.com/NickCao/nixpkgs/commit/2cb96de17b9dad600c7bb1a2a14e0a4a6f83933c
3. Start VM test with `nix-build '<nixpkgs/nixos/tests/noto-fonts.nix>'`

### Expected behavior
No tofu, everything renders properly.

### Screenshots
See https://github.com/NixOS/nixpkgs/pull/156080#issuecomment-1019016416 for proper rendering of the VM test.
Improper rendering with the variable fonts looks like:
![image](https://user-images.githubusercontent.com/322214/150623490-a5ced7e5-a194-45f1-b599-50b0fb1e1a3e.png)

### Additional context
Fedora is switching to variable fonts for Noto non-CJK ([link](https://fedoraproject.org/wiki/Changes/DefaultToNotoFonts)). The plan for now is to wait and see if they encounter this problem and fix it, and check back sometimes around Fedora 36 release finalization (2022-04-14). But of course if someone wants to debug it they're welcome to.

### Notify maintainers
I'm the maintainer of the Noto fonts, this is just a tracking issue so I don't forget.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156131
