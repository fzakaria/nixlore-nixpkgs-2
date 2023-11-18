From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1password-gui doesn't support PAM
Date: Sat, 18 Nov 2023 11:11:40 +0000
Message-ID: <240810.c1817479040@nixpkgs.nixlore.dev>
In-Reply-To: <240810@nixpkgs.nixlore.dev>
References: <240810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240810#issuecomment-1817479040
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you can follow that through - the polkitPolicyOwner is passed in the package here https://github.com/NixOS/nixpkgs/blob/nixos-23.05/nixos/modules/programs/_1password-gui.nix#L39 and then used inside the package here https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/applications/misc/1password-gui/linux.nix#L106 to write the needed policy-file.

You only need the _1password-gui option for the desktop-application, _1password is for the op-cli.
