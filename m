From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild cannot be made to build locally with a remote target
Date: Thu, 19 Jan 2023 01:01:45 +0000
Message-ID: <211459.c1396306843@nixpkgs.nixlore.dev>
In-Reply-To: <211459@nixpkgs.nixlore.dev>
References: <211459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211459#issuecomment-1396306843
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good points, and there definitely should be a way to force building on the local host. Hopefully it can be achieved without reverting to the original behaviour, since that was both confusing (why was only "localhost" special, and not "127.0.0.1", "::1", "localhost.localdomain", "foo.local", etc?) and technically incorrect ([the "localhost" string does not necessarily mean the local host](https://github.com/NixOS/nixpkgs/issues/148918#issuecomment-1124422265)).

Maybe a `--local-build` or similar flag would be a good way to avoid all three issues?
