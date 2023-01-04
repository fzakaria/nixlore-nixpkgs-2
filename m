From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: transmission leaks memory
Date: Wed, 04 Jan 2023 01:58:50 +0000
Message-ID: <207047.c1370403081@nixpkgs.nixlore.dev>
In-Reply-To: <207047@nixpkgs.nixlore.dev>
References: <207047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207047#issuecomment-1370403081
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the patch may be at fault, it's worth noting that there are a [bunch of known memory leaks in transmission 3.00](https://github.com/transmission/transmission/issues/3055), that have been fixed subsequently. We're still running 3.00 in nixpkgs because there's been no non-beta release since -- the next release has been slow as a result of transmission being rewritten in C++. 4.0.0-beta.2 is available, perhaps it might be worth packaging this as a separate `transmissionUnstable` package or such?
