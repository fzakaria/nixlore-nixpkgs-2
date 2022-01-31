From: "DolphinChips" <DolphinChips@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: anki: runtime error when submitting an answer
Date: Mon, 31 Jan 2022 14:24:15 +0000
Message-ID: <157523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157523
X-GitHub-Login: DolphinChips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When submitting an answer to a card with type "Basic (type in the answer)", pop-up appears containing Python backtrace, which in turn contains `AttributeError`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Create a new deck and add a card with a type "Basic (type in the answer)"
2. Review a card from that deck
3. Try to submit an answer

### Expected behavior
Anki proceeds to a next card and no error appears

### Additional context
This bug was first found in https://bugs.gentoo.org/795309 and has been pinpointed to Anki using `HTMLParser.unescape` method, which was undocumented and only existed in Python 3.8. That report also contains a patch, I tested it on my local machine and it works.

### Notify maintainers
@oxij @Profpatsch 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.93, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(insep): `"nixos-unstable-22.05pre342525.59bfda72480"`
 - channels(root): `"nixos-21.11.335526.6c4b9f1a2fd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/157523
