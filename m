From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-unwrapped: add nss to LD_LIBRARY_PATH
Date: Sat, 13 Aug 2022 21:48:05 +0000
Message-ID: <182069.c1214227023@nixpkgs.nixlore.dev>
In-Reply-To: <182069@nixpkgs.nixlore.dev>
References: <182069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182069#issuecomment-1214227023
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That would be great.

> I don't know much about Discord's packaging but perhaps it would be possible to use autoPatchelfHook instead of setting LD_LIBRARY_PATH?

> autoPatchelfHook will not work for dlopened libraries. Not sure what the ratio of linked/loaded libraries is.

@jtojnar is this still true? From `dlopen(3)`:

> o   (ELF only) If the calling object contains a DT_RUNPATH tag, then the directories listed in that tag are searched.

Since autoPatchelfHook *already* adds nss to discord's DT_RUNPATH, would simply removing nss from LD_LIBRARY_PATH be enough? Could this also be done for other libs?
