From: "jenselofsson" <jenselofsson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pixelfed nixos module can't serve images
Date: Mon, 14 Aug 2023 12:54:49 +0000
Message-ID: <235147.c1677263119@nixpkgs.nixlore.dev>
In-Reply-To: <235147@nixpkgs.nixlore.dev>
References: <235147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235147#issuecomment-1677263119
X-GitHub-Login: jenselofsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue for me, even after the bump to 0.11.8 here: https://github.com/NixOS/nixpkgs/pull/238307

My theory is that Pixelfed still sets incorrect permissions for images created in app/public. The fix that @wlcx linked to https://github.com/pixelfed/pixelfed/commit/22da2647c7f28f7e1d6a588f4549c3326aee9356 only fixes the permissions for images stored as "local", and not as "public":
https://github.com/pixelfed/pixelfed/blob/dev/config/filesystems.php#L61

The the pixelfed-module seems to store the images in storage/app/public/.../ which is why I think that they are getting the incorrect permissions.

That is at least my thoughts on it without doing too much digging around.
