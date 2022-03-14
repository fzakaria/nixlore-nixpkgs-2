From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bcachefs: unstable-2022-01-12 -> unstable-2022-03-09
Date: Mon, 14 Mar 2022 08:43:06 +0000
Message-ID: <163433.c1066517661@nixpkgs.nixlore.dev>
In-Reply-To: <163433@nixpkgs.nixlore.dev>
References: <163433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163433#issuecomment-1066517661
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak it's related to the differences in our PAM config compared to other distributions, as well as the systemd keyring isolation thing. There are plenty of contexts in other distros where manual linking will not be required, which I guess is why the docs don't mention it.

The unlock command uses the password to decrypt the key material and write it to @u. The mount command reads recursively from @s, which fails if @s doesn't link to @u.

I don't believe my commit includes the new allocator, so that shouldn't be a blocker on this PR.
