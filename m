From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jre_minimal: strip libraries
Date: Wed, 28 Apr 2021 15:25:50 +0000
Message-ID: <115523.c828548225@nixpkgs.nixlore.dev>
In-Reply-To: <115523@nixpkgs.nixlore.dev>
References: <115523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115523#issuecomment-828548225
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm even more interested in having a test case now.

I made a basic start in https://github.com/NixOS/nixpkgs/pull/121043, feedback welcome.

>  I wonder if we should define another jre variation with only a couple of frequently used modules. `headless` is quite big, but we shouldn't define too many distinct variations, because that creates duplication bloat.

I think we should follow the approach that AFAIK upstream recommends and other distro's also follow, which is to use the full JDK for 'general-purpose' systems and only use jlink'ed 'minimal' JRE's for bespoke systems (i.e. not in nixpkgs).

If you create 'variations', before you know it a typical system will include multiple of those 'variations', defeating the original purpose.
