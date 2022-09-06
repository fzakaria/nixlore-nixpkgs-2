From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Feature Request: Diffing NixOS systems
Date: Tue, 06 Sep 2022 18:30:37 +0000
Message-ID: <190033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190033
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**The Feature**

It would be nice if we could diff two NixOS modules / systems, comparing the options that have been set. Mostly for the purpose of seeing what's changed between two versions of the same one.

**Challenges**

- functions are not comparable
- if you try to evaluate the whole configuration, you will encounter options that have not been set which will throw errors

**Existing Solutions**

Right now there are three related things that I'm aware of
1. You can diff the NAR Hashes of the systems. This will tell you if they're the same or different, but not anything more detailed than that.
2. [nix-diff](https://github.com/Gabriella439/nix-diff), which compares the output directories. The output is hard to read and ignores all of the semantic information available in the nix code.
3. [nvd](https://gitlab.com/khumba/nvd), which tells you specifically what packages have been added / removed / changed versions

This is inspired also by terraform's `plan` command, which shows what changes will be applied before you apply them.

CC @infinisil @fricklerhandwerk

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190033
