From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud25: use openssl 1.1 as a PHP extension to fix RC4 encryption
Date: Fri, 24 Feb 2023 22:02:09 +0000
Message-ID: <198470.c1444580175@nixpkgs.nixlore.dev>
In-Reply-To: <198470@nixpkgs.nixlore.dev>
References: <198470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198470#issuecomment-1444580175
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A fix for the root issue is coming up in Nextcloud 26 : https://github.com/nextcloud/server/issues/32003#issuecomment-1443547680

Tagging maintainers of Nextcloud so that they be notified about this coming change : 
@schneefux @bachp @globin @fpletz

I guess this fix needs a tweak so that it can only be used on `pkgs.nextcloud25` and lower, once `pkgs.nextcloud` defaults to Nextcloud 26.

Should I be trying my hand at making a PR to adapt the Nextcloud module to  take into account that fix should be allowed to **run only** on NC25 and lower versions. And ignore the fix for NC26 by using the function `versionOlder` and `cfg.package.version` ? 

I'd guess some testing would be needed to make sure nothing breaks down on NC26, there are only beta version of the server, so testing will have to wait and will be possible when NC26 stable or a release candidate is out.

tl;dr :
Nextcloud 26 will not depend on OpenSSL for RC4 server side encryption (AFAIK downgrading OpenSSL will not be necessary anymore for server side encryption to be working), see these pending PR for Nextcloud 26 for more information (both PRs were merged in Nextcloud 26 beta 5) : https://github.com/nextcloud/server/pull/36173#issuecomment-1441380510 https://github.com/nextcloud/server/pull/35916
