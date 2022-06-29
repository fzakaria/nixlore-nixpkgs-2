From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poac: init at 0.4.1
Date: Wed, 29 Jun 2022 23:43:37 +0000
Message-ID: <178258.c1170598830@nixpkgs.nixlore.dev>
In-Reply-To: <178258@nixpkgs.nixlore.dev>
References: <178258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178258#issuecomment-1170598830
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

About the `FetchContent` CMake issue, I think I need to clarify a thing or two.

Sometimes the build manager can download extra content.

Some build managers allow you to "cache" the downloads; it allows us to emulate the download phase (using our `fetch...` tools).
Meson is an explicit example. Indeed I packaged some software made in Meson and it was not much hard.

On the other hand, I remember I read the documentation of Meson and some of their downloaders basically ignore any caching; it forced me to patch the source code.

That being said, can you verify if Cmake's `FetchContent` allows caching?
