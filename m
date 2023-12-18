From: "pjones" <pjones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Long boot with devices with ":" in path
Date: Mon, 18 Dec 2023 20:16:41 +0000
Message-ID: <249836.c1861530715@nixpkgs.nixlore.dev>
In-Reply-To: <249836@nixpkgs.nixlore.dev>
References: <249836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249836#issuecomment-1861530715
X-GitHub-Login: pjones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be considered a bug.

There are *a lot* of paths in `/dev/disk/*` that have colons in their name (including RAID UUID devices).  Requiring users to know that devices with colons in their name are treated special is unreasonable, especially if it's not documented.

If bcachefs requires this then I think we need a new configuration option or the stage 1 `waitDevice` function needs to be extended so it considers the file system type before setting `IFS`.

@Madouura @Mic92
