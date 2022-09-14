From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: remove "stray" reference from its BEAM artifacts
Date: Wed, 14 Sep 2022 19:24:49 +0000
Message-ID: <191200.c1247206429@nixpkgs.nixlore.dev>
In-Reply-To: <191200@nixpkgs.nixlore.dev>
References: <191200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191200#issuecomment-1247206429
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to issue a very brief check via SSH, after stripping the file the reference is gone.

Therefore I think the proper solution is to actually change `mixRelease` to conditionally strip debug symbols.

This seems to reduce closure size even more :D The file in question shrunk from 252kiB to 144kiB.

I will close this PR and continue to work on the stripping in `mixRelease` later.
