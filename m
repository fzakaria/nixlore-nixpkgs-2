From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.tophat not working
Date: Wed, 09 Nov 2022 13:05:55 +0000
Message-ID: <194524.c1308722401@nixpkgs.nixlore.dev>
In-Reply-To: <194524@nixpkgs.nixlore.dev>
References: <194524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194524#issuecomment-1308722401
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most GNOME Shell extensions are automatically packaged so they might not work when they depend on other libraries. Then, they need to be patched [as described in the Nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-unwrappable-package-gnome-shell-ext).

The preferred way is to patch the extension in Nixpkgs so that it works out of the box for other people as well. But it is a bit involved process:

https://github.com/NixOS/nixpkgs/blob/59f6a93082032f9053e69dd0477368bcf63a680b/pkgs/desktops/gnome/extensions/extensionOverrides.nix#L61-L70

cc @rhoriguchi @piegamesde
