From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-dotnet-module: avoid `/run/user` for downloading packages
Date: Fri, 06 Jan 2023 19:23:18 +0000
Message-ID: <209357.c1374032403@nixpkgs.nixlore.dev>
In-Reply-To: <209357@nixpkgs.nixlore.dev>
References: <209357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209357#issuecomment-1374032403
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, but this is an obscure edge case. These users either have huge amounts of RAM or will know how to help themselves with a mount namespace.

User frustration due to filled up RAM is far more frequent. I just spent an annoying amount of time debugging this, because this issue only appears inside `nix-shell`. And calling the deps fetcher inside `nix-shell` is probably a frequent use case.
I think switching to `/tmp` is the most pragmatic solution here.
