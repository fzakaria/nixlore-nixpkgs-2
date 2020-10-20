From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aliases.nix: always include attr name in error msg
Date: Tue, 20 Oct 2020 20:03:05 +0000
Message-ID: <101210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101210
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `pkgs/top-level/aliases.nix`, `throw` was used to make packages that were removed error with a more useful message than `attribute 'foobar' missing, at <location>`.

However, if the error message doesn't include the package's attribute name, it can be difficult to determine what caused it. For example, here's what building a configuration that referenced `ytop` looked like recently (see #101098):
```
$ nixos-rebuild switch
building Nix...
building the system configuration...
error: Abandoned by upstream. Consider switching to bottom instead
(use '--show-trace' to show detailed location information)
```
Therefore, we modify string values in `aliases.nix` to prefix `Attribute foobar in <nixpkgs> has been removed` to the reason message. This makes the removed reasons a bit shorter and provides a place to unilaterally improve these error messages in the future, rather than with one-off changes or large sets of manual fixes.

Built/tested on NixOS.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/101210
base-commit: 37eb705a65b487046b7200dd960d549b9493cf2b
