From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stm32cubemx: 6.0.1 -> 6.2.1
Date: Mon, 26 Apr 2021 07:13:23 +0000
Message-ID: <120341.c826571455@nixpkgs.nixlore.dev>
In-Reply-To: <120341@nixpkgs.nixlore.dev>
References: <120341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120341#issuecomment-826571455
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Caused by: java.lang.reflect.InaccessibleObjectException: Unable to make field private final java.util.Comparator java.util.TreeMap.comparator accessible: module java.base does not "opens java.util" to unnamed module @13663f96

This is due to the fact that JDK16 has become more strict about reflective access across modules. Thanks for reporting upstream, and good find that it looks like it's already fixed in the newer version of xstream.

> I tried it with jdk11 as suggested, and that seems to work perfectly :tada: 

Nice!

> Should I squash the commits or will you merge them as-is?

If you could squash that'd be great!
