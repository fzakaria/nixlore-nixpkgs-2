From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.package: only call toDerivation when necessary
Date: Fri, 11 Mar 2022 00:44:26 +0000
Message-ID: <163443.c1064658013@nixpkgs.nixlore.dev>
In-Reply-To: <163443@nixpkgs.nixlore.dev>
References: <163443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163443#issuecomment-1064658013
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    environment.systemPackages = [ "/nix/store/<hash>-foo" ];

Without a context this will produce a system configuration that, despite containing the text of that path, does have a reference to it in the Nix db, leading to the possibility that `<hash>-foo` will be garbage collected while the system configuration is active.
