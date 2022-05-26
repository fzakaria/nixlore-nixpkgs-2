From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntfs3g: 2021.8.22 -> 2022.5.17
Date: Thu, 26 May 2022 14:46:30 +0000
Message-ID: <174736.c1138657281@nixpkgs.nixlore.dev>
In-Reply-To: <174736@nixpkgs.nixlore.dev>
References: <174736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174736#issuecomment-1138657281
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sigh. Using nixpkgs's autoconf means that now we're succeeding at finding libintl.h on Darwin when it was failing before (see e.g. https://hydra.nixos.org/log/lw9f1g3c4ysfz7ayr5vpr81mfh1hi4g9-ntfs3g-2021.8.22.drv from the last Hydra eval, `checking libintl.h usability... no`). So ntfs-3g tries to use libintl and fails to link because that needs a separate library on Darwin.

Should be fixed by explicitly listing gettext in buildInputs, as per https://github.com/NixOS/nixpkgs/blob/634141959076a8ab69ca2cca0f266852256d79ee/pkgs/development/libraries/gettext/gettext-setup-hook.sh#L11
