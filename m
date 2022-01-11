From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcsclite ships a systemd service unit with an unreplaced ${prefix} variable
Date: Tue, 11 Jan 2022 11:49:55 +0000
Message-ID: <148538.c1009887524@nixpkgs.nixlore.dev>
In-Reply-To: <148538@nixpkgs.nixlore.dev>
References: <148538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148538#issuecomment-1009887524
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fixes PR is merged, but if a stable user (`nixos-21.11`, etc.) wants to solve these issues, he could be:
1. Use nix overlays, let `pcsclite` = the package from newer channel, this will cause rebuild of all package that depends on it.
2. Use `lib.mkForce` to override attribute of `systemd.service.pcscd`, which is tedious and error-prone.

So I suggest either we add an option to allow specific the package,or backport the changes to stable branch...?
