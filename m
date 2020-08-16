From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-generic-builder: Use args ? attr for passthru (closes #94246)
Date: Sun, 16 Aug 2020 01:52:18 +0000
Message-ID: <94251.c674467145@nixpkgs.nixlore.dev>
In-Reply-To: <94251@nixpkgs.nixlore.dev>
References: <94251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94251#issuecomment-674467145
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would make sense. `preConfigure` would be `""` on linux, which the previous would have eaten. Now it passes it along.

If I recall the shell scripts that do the actually building, they don't distinguish between not set and set to empty, so it won't change the result, but it will change the hash.

Technically you do a quoted attribute name expression on the LHS that returns null if you don't want the attribute to avoid passing in `""`, but it isn't very standard.
