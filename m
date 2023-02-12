From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-yubikey: 0.3.2 -> 0.3.3
Date: Sun, 12 Feb 2023 02:54:38 +0000
Message-ID: <215840.c1426928404@nixpkgs.nixlore.dev>
In-Reply-To: <215840@nixpkgs.nixlore.dev>
References: <215840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215840#issuecomment-1426928404
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NickCao good catch, I wonder why `builtins.fetchTarball` didn't fail on the SHA mismatch? I've built it locally. Let me reset both SHAs to zeros and rebuild

This is how fixed output derivations work. If you already have the store path corresponding to the hash, the build would not be attempted, thus there would be no failures.
