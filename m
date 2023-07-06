From: "MrFreezeex" <MrFreezeex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonmail-bridge Get version_linux.json context canceled error
Date: Thu, 06 Jul 2023 00:19:51 +0000
Message-ID: <241787.c1622724739@nixpkgs.nixlore.dev>
In-Reply-To: <241787@nixpkgs.nixlore.dev>
References: <241787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241787#issuecomment-1622724739
X-GitHub-Login: MrFreezeex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah so the "real error" is actually the help text. What probably happen is that the bridge use goroutine and cancel other requests instead of checking early that it should exit and print the help message directly.

So for instance if you run `protonmail-bridge -c` it should get you to the cli and you should be able to do stuff in there.
