From: "ob7" <ob7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP xsl extension broken
Date: Sat, 07 Aug 2021 03:31:28 +0000
Message-ID: <125264.c894598150@nixpkgs.nixlore.dev>
In-Reply-To: <125264@nixpkgs.nixlore.dev>
References: <125264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125264#issuecomment-894598150
X-GitHub-Login: ob7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whats your config for installing it?  I got same error when installing using:
(php.withExtensions ({ all, ... }: with all; [ xsl ]))
but it works for me when using:
(php.withExtensions ({ enabled, all }: enabled ++ [ all.xsl ]))

code is from https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/php.section.md

My problem is composer is not finding xsl, and the error message suggests its not loading the same ini files as cmdline php somehow.
