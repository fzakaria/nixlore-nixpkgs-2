From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some plugins for haskell-language-server 8.10.7 are missing
Date: Sun, 10 Apr 2022 09:31:02 +0000
Message-ID: <168064.c1094228947@nixpkgs.nixlore.dev>
In-Reply-To: <168064@nixpkgs.nixlore.dev>
References: <168064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168064#issuecomment-1094228947
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They were disabled in 77b623d5a2b4 which I think was because they were disabled by default for 9.0.1 (as those plugins don't support GHC 9.0.1), so `hackage2nix` wouldn't provide their dependencies. I think it should still be possible to re-enable them if we provide the necessary dependencies via `addBuildDepends`.

Seems like this was done because of this problem: https://github.com/haskell/haskell-language-server/issues/2728; Probably not impossible to work around though?
