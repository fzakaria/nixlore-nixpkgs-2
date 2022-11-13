From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] edk2: fix build on x86_64-darwin
Date: Sun, 13 Nov 2022 23:15:58 +0000
Message-ID: <199940.c1312849524@nixpkgs.nixlore.dev>
In-Reply-To: <199940@nixpkgs.nixlore.dev>
References: <199940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199940#issuecomment-1312849524
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce the problem by disabling sandboxing. `edksetup.sh` uses `whereis` to locate Python, which picks up `/usr/bin/python3` when sandboxing is disabled on Darwin. I opened https://github.com/NixOS/nixpkgs/pull/201095 with a fix.
