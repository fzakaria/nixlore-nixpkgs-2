From: "jcgruenhage" <jcgruenhage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: enable ldns
Date: Sat, 28 Oct 2023 07:44:02 +0000
Message-ID: <259459.c1783736819@nixpkgs.nixlore.dev>
In-Reply-To: <259459@nixpkgs.nixlore.dev>
References: <259459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259459#issuecomment-1783736819
X-GitHub-Login: jcgruenhage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that supporting DNSSEC validation in ssh directly has a few advantages, because it's the easiest way to ensure it just works. Those distros that don't ship with ldns enabled (and that's fairly big ones, like Debian and Fedora), ensure that it just works by having a validating system resolver in place by default. Since nixpkgs is also heavily used outside of NixOS installations, that can't be taken for granted, even if the validating system resolver became a default. Quite a few other distros do ship with ldns enabled, like Arch Linux, Chimera Linux, FreeBSD, Gentoo, HomeBrew and Void Linux.
