From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] castopod: 1.6.4 -> 1.6.5, some fixes
Date: Mon, 20 Nov 2023 00:59:12 +0000
Message-ID: <260518.c1818053460@nixpkgs.nixlore.dev>
In-Reply-To: <260518@nixpkgs.nixlore.dev>
References: <260518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260518#issuecomment-1818053460
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000, how do you think, is it ok to generate an mp3 file of size 500 MB in a derivation used in the test? https://github.com/NixOS/nixpkgs/pull/260518/files#diff-a00be17539b40d94bcca7ade61a6e663976485c6a45ac5d76cfb6b843768fe43R34-R46
It uses `sox` and `lame` packages to generate one. But I'm afraid changes in these will provoke rebuilds of the file and take up disk space for Hydra.
It's used only for tests and not part of the castopod package, so it won't go into public cache. And Hydra might garbage collect them?
