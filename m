From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: archive on Darwin embed date
Date: Thu, 06 Jul 2023 12:54:03 +0000
Message-ID: <240014.c1623630504@nixpkgs.nixlore.dev>
In-Reply-To: <240014@nixpkgs.nixlore.dev>
References: <240014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240014#issuecomment-1623630504
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you only want that you can pass the `ZERO_AR_DATE` environment variable: https://github.com/opensource-apple/cctools/blob/fdb4825f303fd5c0751be524babd32958181b3ed/ar/archive.c#L323C15-L323C27.

But it's still possible to have non determinism because of the uid and gid, especially when using the nix daemon. I don't think non-determinism because of the file mode is an issue since we don't support nix store on weird filesystems that don't return sensible modes.

Also if we use an old version of ar, we might have to work around a bug that was fixed back in Xcode 8, but I doubt even our oldest apple sdk / stdenvs are that old: https://github.com/facebook/buck/commit/55d4678568fe5eee77c289b50c6822252e091bb5.
