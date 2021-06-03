From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] samba: add python dependencies to buildInputs
Date: Thu, 03 Jun 2021 02:38:20 +0000
Message-ID: <125105.c853516611@nixpkgs.nixlore.dev>
In-Reply-To: <125105@nixpkgs.nixlore.dev>
References: <125105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125105#issuecomment-853516611
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, sorry for being so pushy, this is also broken on release-21.05 and I'm in a hurry to get that fixed.

The package still failed to build, so here is what I changed:

- Move `python3Packages.dnspython` over into the domain controller section, it is used in a dnsupdate script, not part of LDAP
- Fixed LDAP by including `openldap.dev` output, instead ouf the default `openldap.out`
- Finally remove `enableGlusterFS` from `samba4Full` to unbreak the package
