From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell packages with separate bin outputs fail due to a reference cycle on aarch64-darwin
Date: Sun, 09 Jan 2022 13:12:23 +0000
Message-ID: <140774.c1008295695@nixpkgs.nixlore.dev>
In-Reply-To: <140774@nixpkgs.nixlore.dev>
References: <140774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140774#issuecomment-1008295695
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can always try to upstream stuff. Getting stuff in GHC should be fairly easy, getting stuff into Cabal might require a bit more cajoling.

I still think Version should be set via `cabal_macros`, e.g. made available as some VERSION value. We already have VERSION values in the cabal macros. It might already be in there. So just use `CPP` + the version value from the cabal_macros, instead of reaching into the Paths_ module. Again Paths_ module is wrong on so many levels.
