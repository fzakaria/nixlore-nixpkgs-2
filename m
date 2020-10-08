From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor: fix and improve the service
Date: Thu, 08 Oct 2020 14:24:58 +0000
Message-ID: <93457.c705606683@nixpkgs.nixlore.dev>
In-Reply-To: <93457@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457#issuecomment-705606683
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Correct, I do not know (for sure at least). Still, import-from-derivation is better avoided in the official nixpkgs repo (not sure if there's some rule on that) and it's intentionally disabled on Hydra.nixos.org.

@vcunat, using `closureInfo` is an important helper to write and maintain AppArmor profiles, I don't understand why it should not be used in the official Nixpkgs?

AFAICS `closureInfo` is already used, but only in NixOS: https://github.com/NixOS/nixpkgs/blob/19ac436cf5bfbe3c5ebee766530c3f66f8207fb0/nixos/modules/security/systemd-confinement.nix#L176
But in the AppArmor case it makes more sense to call `closureInfo` when building the packages (hence in Nixpkgs) because:
1. this is where dependencies are selected (using build parameters and such) and easily filterable **at the program level** instead of the package level. For instance, dependencies of `ping` are not necessarily the same than `tftpd`'s, tough they share the same `iputils` package. So, if one would do like `systemd-confinement.nix` and derive rules restraining `ping` based upon its `iputils` package, one would get a profile more permissive than necessary. In that case it may not be an important security concern, but in other packages it may.
2. AppArmor is path-based, hence applies to program that may me called manually (eg. `ping`) not just to systemd services.
