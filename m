From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] janet: 1.16.1 -> 1.20.0
Date: Tue, 04 Jan 2022 10:09:03 +0000
Message-ID: <150618.c1004677186@nixpkgs.nixlore.dev>
In-Reply-To: <150618@nixpkgs.nixlore.dev>
References: <150618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150618#issuecomment-1004677186
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`net/write` don't return if `net/read` is being called in another fiber.  If we insert `(ev/sleep 1)` before `net/read`, it works.  The official binary don't suffer from this; it works even if `(ev/sleep 1)` is inserted before `net/write`.

1.16.1 also have this problem.  I propose disabling that test, adding `broken = stdenv.isDarwin`, and merging this PR anyway.
