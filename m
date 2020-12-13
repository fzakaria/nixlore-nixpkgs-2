From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: acme: wrong permssions for .well-known/acme-challenge/* / 403
Date: Sun, 13 Dec 2020 22:17:14 +0000
Message-ID: <106603.c744077592@nixpkgs.nixlore.dev>
In-Reply-To: <106603@nixpkgs.nixlore.dev>
References: <106603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106603#issuecomment-744077592
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, reading over this again I understand what you're really highlighting here. I will change the UMask to `0023`. This is safe enough as lego does a good job at not outputting sensitive files with the wrong permissions, and we have our own chmods in the renew script to do the same thing.
