From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox gets wrong timezone on NixOS
Date: Sat, 08 Jul 2023 08:16:27 +0000
Message-ID: <238025.c1626907607@nixpkgs.nixlore.dev>
In-Reply-To: <238025@nixpkgs.nixlore.dev>
References: <238025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238025#issuecomment-1626907607
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> with firefox 115 timezone issue is back ... I guess until we hear back from upstream workaround is to set TZ

` (if (lib.versionAtLeast version "115") then icu else icu72)`
115 is not pinned with icu72. 

https://bugzilla.mozilla.org/show_bug.cgi?id=1839287
@mweinelt Until upstream fixes the issue(I doubt that's gonna be any time soon), shall we just pin icu72 for every firefox on-wards or forget about icu72 and create a TZ wrapper instead?
