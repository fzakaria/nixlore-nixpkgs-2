From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build the large Terminus font into the kernel
Date: Thu, 12 Jan 2023 10:07:00 +0000
Message-ID: <210205.c1380091892@nixpkgs.nixlore.dev>
In-Reply-To: <210205@nixpkgs.nixlore.dev>
References: <210205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210205#issuecomment-1380091892
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more research notes:
- It seems all the in-kernel fonts are [CP437](https://en.wikipedia.org/wiki/Code_page_437#Character_set), which makes sense given Linux's history. This charset has basic Latin support (with a few accented letters), and a subset of the Greek alphabet (useless for i18n purposes).
- NixOS's current default `console.font` is [Latin-2](https://en.wikipedia.org/wiki/ISO/IEC_8859-2), which is designed for Central and Eastern-European languages using the Latin script. It doesn't cover enough characters for French, for example. Hardly an upgrade over the above, I don't think changing this would break much.
- The current hidpi default (Terminus's v variant, uses the uni/xos4-2.uni character table in source) is a 512 character font. This covers about a third of Terminus's full set, and includes a whopping 225 Latin, 47 Greek, and 101 Cyrillic characters. The remaining 139 are special characters and are less relevant to i18n support. This should easily cover most European languages, but it's still very euro-centric. It's also inconsistent with the base default.
- The kernel console deliberately has limited unicode support, and as far as I can tell, it can only handle 256 and 512 character fonts, plus a simple codepoint to glyph mapping. It's not really suited for casual use, and i18n support can only go so far (for example, I'm not sure it's possible to reasonably support CJK scripts). Proper i18n can only happen in userspace.
