From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sbt pkg does not use prescribed JDK instance
Date: Thu, 18 Aug 2022 04:06:32 +0000
Message-ID: <186913.c1219018800@nixpkgs.nixlore.dev>
In-Reply-To: <186913@nixpkgs.nixlore.dev>
References: <186913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186913#issuecomment-1219018800
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is in fact how Nix is supposed to work. The overlay solution is somewhat of a large hammer, as that will configure every package which uses `jre` to use that particular one.

Another solution is to say `sbtWithJRE = pkgs.sbt.override { jre = pkgs.jre11 };` to set that input for just that sbt.
