From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubikey-manager: 4.0.9 -> 5.0.0
Date: Thu, 03 Nov 2022 06:53:33 +0000
Message-ID: <198958.c1301709032@nixpkgs.nixlore.dev>
In-Reply-To: <198958@nixpkgs.nixlore.dev>
References: <198958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198958#issuecomment-1301709032
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing @Lassulus, much appreciated!

The major version change of yubikey-manager indicates breaking changes to prior versions, so it doesn't surprise me that [yubikey-manager-qt](https://github.com/Yubico/yubikey-manager-qt), which has not seen a release or updates in about a year, doesn't work with yubikey-manager 5.x (see also [yubikey-manager-qt#328](https://github.com/Yubico/yubikey-manager-qt/issues/328)).

First thing that comes to mind is to copy the current, i.e. prior to the changes in this PR, `yubikey-manager/default.nix` to `yubikey-manager/40.nix`, declare `yubikey-manager40` in `pkgs/top-level/all-packages` based on `40.nix` and make the yubikey-manager-qt derivation depend on that.

What do you think?
In case you agree that the changes outlined above are a viable path forward I'm happy to amend this PR accordingly.
