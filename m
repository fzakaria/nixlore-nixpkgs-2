From: "teu5us" <teu5us@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Reusing quicklisp-to-nix
Date: Thu, 16 Dec 2021 09:44:18 +0000
Message-ID: <150941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150941
X-GitHub-Login: teu5us
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using quicklisp packages is not really convenient currently. I think we could make it a little better with some suble changes.

# quicklisp-to-nix shell

A local shell is used to generate expressions for quicklisp packages in the nixpkgs tree. It cannot be copied to a directory and used directly because relative paths are used (lines 2 and 4).

I wonder if all the required dependencies can be included with `quicklisp-to-nix`. For now at least I rewrote the paths with `pkgs.path` in a local shell.

# generated quicklisp-to-nix.nix

`quicklisp-to-nix.nix` also uses a relative path `./define-package.nix`, so it cannot be used without editing in a local shell.

Perhaps `buildLispPackage` could be inherited like clwrapper. An absolute path with `pkgs.path` also works, but does not seem right to me.

# quicklisp-to-nix-overrides.nix missing

`quicklisp-to-nix-overrides.nix` is not created by the generator if no such file exists and has to be manually copied over to the local shell.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150941
