From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vscode-with-extensions: allow extensions from user home
Date: Thu, 23 Dec 2021 10:07:34 +0000
Message-ID: <151219.c1000188325@nixpkgs.nixlore.dev>
In-Reply-To: <151219@nixpkgs.nixlore.dev>
References: <151219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151219#issuecomment-1000188325
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That might be an option, the current version doesn't build on macOS, but previous versions did so maybe the fix isn't too hard: [rpodgorny/unionfs-fuse#101](https://github.com/rpodgorny/unionfs-fuse/issues/101).
> 
> But I think rather than going down that path, it's simpler to make the codepath requiring fuse conditional, and only have it on linux: since fuse on macOS requires a separate kernel extension, it shouldn't be required anyway, and it should still be possible for the user to use vscode with extensions not from the home directory without it.

Note that it should be optional as https://github.com/NixOS/nixpkgs/blob/e16593e5a2c3b27386554bac24f356ce124add60/pkgs/applications/editors/vscode/with-extensions.nix#L98 should made it fallback on setting the extension dir to the store path.

However I have not checked it yet so do not take my word for it.
