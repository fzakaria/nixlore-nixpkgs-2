From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Speed up application startup by using `ld.so.cache`
Date: Wed, 21 Dec 2022 03:04:05 +0000
Message-ID: <207061.c1360792436@nixpkgs.nixlore.dev>
In-Reply-To: <207061@nixpkgs.nixlore.dev>
References: <207061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207061#issuecomment-1360792436
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Edit: This is a great PR btw -- very concise if it works. Only unfortunate thing is patching but maybe you can upstream something to make it configurable based on an ELF file section.

It does work; I've tested it with `hello`, and any Guix user has been using it since last year. Not sure how much credit I can take, since it's just some Bash + the Guix folks' patch, but thank you :)

I think an advantage to this solution is definitely that it's minimally invasive and concise, as you mention.

> It has the added benefit of supporting LD_LIBRARY_PATH which the other options don't (maybe though that's a feature?)

(Why doesn't Shrinkwrap support it, since it just lifts dependencies up to the parent ELF?)
