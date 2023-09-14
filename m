From: "musteresel" <musteresel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Allow vscode fhs to configure extraOutputsToInstall
Date: Thu, 14 Sep 2023 09:45:31 +0000
Message-ID: <255083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255083
X-GitHub-Login: musteresel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/11419311288d6b186e96b55b682cd9d4f2ff20a8/pkgs/applications/editors/vscode/generic.nix#L172

I'm trying to get flutter running via vscode, and am using:

~~~
(unstable.vscode.fhsWithPackages (ps: with ps; [cmake ninja clang pkg-config flutter-unwrapped unzip google-chrome gtk3]))
~~~

However, `pkg-config` called from vscode doesn't find gtk3.  I think this is related to this: https://discourse.nixos.org/t/pkg-config-cant-find-gtkmm3-inside-fhsuserenv/8044 with the solution to use `extraOutputToInstall = ["dev"]` when building the fhs env.
Using `gkt3.dev` instead of `gtk3` doesn't help.

-> Is there already a way to set `extraOutputsToInstall` for that fhs env?
-> If not, what would be a good approach to add this feature?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255083
