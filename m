From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: temporal-cli lacks Hydra job for Darwin
Date: Fri, 14 Jul 2023 17:04:19 +0000
Message-ID: <243087.c1636136562@nixpkgs.nixlore.dev>
In-Reply-To: <243087@nixpkgs.nixlore.dev>
References: <243087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243087#issuecomment-1636136562
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aaronjheng I see the issue on master as well—perhaps you had it already built locally? And there’s no Darwin build in [Hydra master](https://hydra.nixos.org/jobset/nixpkgs/trunk#tabs-jobs).

Anyway, my reproducer command above is bad, I think, since the `symlinkJoin` has `allowSubstituters = false`. Perhaps that’s the problem? Opened https://github.com/NixOS/nixpkgs/pull/243518
