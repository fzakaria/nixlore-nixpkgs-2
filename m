From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use of custom home option in transmission result failed to set up mount namespacing error
Date: Mon, 24 Jul 2023 18:09:23 +0000
Message-ID: <183429.c1648371683@nixpkgs.nixlore.dev>
In-Reply-To: <183429@nixpkgs.nixlore.dev>
References: <183429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183429#issuecomment-1648371683
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is that the unit has paths in BindPaths that may not exist yet when pointed at an empty folder and you can see here that https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/torrent/transmission.nix#L265-L275 that the activation script will not create these folders unless you set `services.transmission.downloadDirPermissions` to something non-null, which is a very weird decision to be made tbh but atleast its an easy workaround.
