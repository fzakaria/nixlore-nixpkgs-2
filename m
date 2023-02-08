From: "abyxcos" <abyxcos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dhcpcd: don't solicit or accept ipv6 router advertisements if use static addresses
Date: Wed, 08 Feb 2023 01:56:22 +0000
Message-ID: <209045.c1421836859@nixpkgs.nixlore.dev>
In-Reply-To: <209045@nixpkgs.nixlore.dev>
References: <209045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209045#issuecomment-1421836859
X-GitHub-Login: abyxcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change to after ${cfg.extraConfig} unfortunately breaks IPv6 RS in an incredibly hard to debug way if you assign ULA static addresses to an interface (eg to try and test what is going wrong with your IPv6 config). Unfortunately I don't see any good way from the dhcpcd.conf manpage to fix this. Maybe a warning that static IPv6 and cfg.extraConfig are incompatible when used together?
