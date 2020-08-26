From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: fix /etc/ld-nix.so.preload sharing
Date: Wed, 26 Aug 2020 07:15:23 +0000
Message-ID: <96289.r475212450@nixpkgs.nixlore.dev>
In-Reply-To: <96289@nixpkgs.nixlore.dev>
References: <96289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96289#pullrequestreview-475212450
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good in principle _for this particular use case_.  I'm not at all sure about others.

If you want to replace (part of) glibc, you may want to do it based on its hash.  If you want to replace (part of) some other library, you might want to do it based hash of **that library**.

Moreover, it depends on the nature of the preload &ndash; I've seen many preloads that are just thin API wrappers that are OK to use with basically any version of the library (e.g. any POSIX libc).
