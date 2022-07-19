From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Firefox libs to beginning of LD_LIBRARY_PATH
Date: Tue, 19 Jul 2022 08:54:49 +0000
Message-ID: <119434.c1188783663@nixpkgs.nixlore.dev>
In-Reply-To: <119434@nixpkgs.nixlore.dev>
References: <119434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119434#issuecomment-1188783663
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a bit annoying to have to add things to `LD_LIBRARY_PATH`, because the core of the issue is that environment variables aren't the right tool for this — they're not supposed to leak from Discord to whatever programs it launches.

~I noticed that `firefox-bin` does not have the same problem, and apparently it has `nss` in its RPATH, while `firefox` doesn't. Is this a bug?~ Never mind, that's just because `firefox-bin` uses the same version of `nss` as Discord...
