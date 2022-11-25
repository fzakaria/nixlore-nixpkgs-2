From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-serve-ng: add to top-level packages
Date: Fri, 25 Nov 2022 11:33:22 +0000
Message-ID: <196646.c1327364634@nixpkgs.nixlore.dev>
In-Reply-To: <196646@nixpkgs.nixlore.dev>
References: <196646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196646#issuecomment-1327364634
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Gabriella439 I think the problem is that `hsc2hs` calls the wrong compiler command, which is why I thought `hsc2hs --cc clang++` might help.

If it really is ghc calling the C compiler, then you could hack around it [like here](https://github.com/hercules-ci/hercules-ci-agent/blob/hercules-ci-agent-0.9.8/hercules-ci-cnix-store/hercules-ci-cnix-store.cabal#L50-L51), but I haven't needed that solution since GHC 8.10. (but then, I don't use hsc2hs)
