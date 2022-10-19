From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: init at 5.0.3
Date: Wed, 19 Oct 2022 09:57:35 +0000
Message-ID: <186112.c1283740011@nixpkgs.nixlore.dev>
In-Reply-To: <186112@nixpkgs.nixlore.dev>
References: <186112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186112#issuecomment-1283740011
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I've pushed an update that uses mkDerivation for all the dependencies, rather than having manticore build a bunch of subprojects.

I've also dropped the optional galera dependency: I'm not using clustered mode so can't vouch for if it even works,
it was using a fork from https://github.com/klirichek/galera which is low on details for why it's been
forked, and the existing mariadb-galera package is broken on darwin.
