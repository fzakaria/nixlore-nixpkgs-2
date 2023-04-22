From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoResize and autoFormat should use mount options x-systemd.makefs and x-systemd.growfs instead of custom units
Date: Sat, 22 Apr 2023 11:09:06 +0000
Message-ID: <165256.c1518605399@nixpkgs.nixlore.dev>
In-Reply-To: <165256@nixpkgs.nixlore.dev>
References: <165256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165256#issuecomment-1518605399
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we used this to construct different mkfs.* arguments depending on the filesystem types.

https://github.com/systemd/systemd/blob/main/src/shared/mkfs-util.c#L260 should have some of this logic, at least for most common filesystems today.

I'm a bit unsure about this - the additional options were used once, so all existing installations shouldn't regress if we drop this, and the assertion explains this. Should be fine?
