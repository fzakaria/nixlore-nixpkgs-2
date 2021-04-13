From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Adopt a convention for a *persistent* mutable systemd unit directory.
Date: Tue, 13 Apr 2021 08:57:38 +0000
Message-ID: <119306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119306
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is following up on https://github.com/NixOS/nixpkgs/pull/112891 after it may or may not have broken some extra-container functionality.

cc @flokli 

I understand the desire to decrease divergence from upstream, but we are not upstream and our system does not work the same way. `/run/systemd/system` may be mutable, but it adds a burden on users and applications that did not previously exist with the hard-patched path, if they wish to use persistence. 

The system should provide a mutable persistent directory so that applications and users don't have to worry about modifying system configuration (configuration.nix) or about modifying system state (https://github.com/NixOS/nixpkgs/pull/116455#issuecomment-806510416). There was no need for either of these before and there shouldn't be now. This is functionality that should be provided by the system.

I understand that the proposed alternatives are running some sort of service that restores units on startup to the /run directory, or adding user or application specified search directories. This seems unnecessarily fragile and fragments the ecosystem, when there is no need to.

By removing this function without providing an alternative, you impose an extra burden on applications and users needing to configure their system for said applications, which didn't exist before, and fragments configuration unnecessarily.

cc @erikarvstedt (sorry for all the mentions today)

It doesn't matter that this was an undocumented feature that people just started using, that's a non-argument, Nix* projects are largely undocumented ("self-documenting") anyway. 

I don't care about the actual mechanism used, if you don't like diverging from upstream with that relatively simple-seeming patch; it worked for years, please don't remove it without providing an alternative with feature parity.

Edit: linked wrong PR

---
GitHub: https://github.com/NixOS/nixpkgs/issues/119306
