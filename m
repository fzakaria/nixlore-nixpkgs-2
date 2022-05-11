From: "danth" <danth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /run/opengl-driver is sometimes missing
Date: Wed, 11 May 2022 21:55:52 +0000
Message-ID: <172579.c1124330570@nixpkgs.nixlore.dev>
In-Reply-To: <172579@nixpkgs.nixlore.dev>
References: <172579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172579#issuecomment-1124330570
X-GitHub-Login: danth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This sounds to me like a missing dependency between systemd units.

Turns out that I had a network mount unit which was incorrectly treated as a local filesystem. This created a dependency cycle, which Systemd resolved by skipping the tmpfiles service.

Thanks for pointing me in the right direction!
