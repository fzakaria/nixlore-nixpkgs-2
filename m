From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Reorganize NixOS profile modules ("archetypes"?)
Date: Mon, 05 Sep 2022 11:29:40 +0000
Message-ID: <189840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189840
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Goals:
 - resolve an ambiguity in our terminology
 - organize the NixOS modules better, to manage expectations and improve flexibility

NixOS has its own definition for "profile", which is not to be confused by Nix's definition of "profile". Let's start by renaming "profile" to "archetype" to solve the ambiguity. EDIT: "preset" may be an even better term.

An archetype module is a module that contains configuration that goes into effect unconditionally.
This is in contrast with most other modules, whose functionality is gated behind an "enable" option and a `config = mkIf cfg.enable` or similar.
This is also in contrast with a "configuration module" which is managed by the user and is typically not intended for reuse (although I wouldn't complain if someone didn't call their reusable configuration module an archetype module).

Note that despite being classifiable by technical-ish means, these definitions do not exist within the implementation of the module system. They're entirely for us humans to characterize what is the purpose of a module.

Proposal:

1. Create a new directory `nixos/modules/archetypes` and move all modules that consist of unconditional `config` to this directory.
2. Split modules that contain both options and unconditional `config`, if the "options" logic can exist as regular modules without the unconditional config.

Future work:

3. Refactor the archetypes to form a better hierarchy. Think of system characterizations like `minimal`, `desktop`, `container`, etc. I do not have an opinion on what should go where. Let's not blow up the scope of this issue. Step by step.
4. Note that nixos-hardware also contains many archetypes. We may consider moving those as well, but I'll leave that out of scope as well for the time being.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189840
