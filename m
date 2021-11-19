From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btcpayserver: 1.3.3 -> 1.3.6
Date: Fri, 19 Nov 2021 14:44:30 +0000
Message-ID: <146628.c974131891@nixpkgs.nixlore.dev>
In-Reply-To: <146628@nixpkgs.nixlore.dev>
References: <146628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146628#issuecomment-974131891
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What would be the appropriate level to fix the multiple deps versions? The `dotnet restore` system? The dependency specs in btcpayserver? Or `create-deps.sh`? (I'm not familiar with the dotnet ecosystem.)
I'd like to avoid manually pruning dep versions.

`create-deps.sh` creates `deps.nix` by calling `dotnet restore` and mapping all `$HOME/.nuget/packages/**/*.nuspec` entries to deps.

[Here's a list](https://gist.github.com/88c6d32dcdba48a4de7a16394620c4ec) of btcpayserver deps with multiple versions.
