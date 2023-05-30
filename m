From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Auto format and resize with systemd
Date: Tue, 30 May 2023 13:58:31 +0000
Message-ID: <234877.c1568485851@nixpkgs.nixlore.dev>
In-Reply-To: <234877@nixpkgs.nixlore.dev>
References: <234877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234877#issuecomment-1568485851
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli Can f2fs be resized online? The reason `systemd-growfs` works on the FSes it does is because it knows their ioctls for resizing a live file system while it's mounted. It's ordered *after* its mount unit for this reason.

And @arianvp FWIW this only really affects stage 1 FSes, since stage 2 doesn't have *any* resizing support before this PR. That's also why this PR removes resizing from stage 1 in its entirety; it resizes live, mounted file systems in stage 2 instead.
