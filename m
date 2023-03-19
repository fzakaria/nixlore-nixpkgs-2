From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsautocomplete: init at 0.58.2
Date: Sun, 19 Mar 2023 10:19:48 +0000
Message-ID: <206407.r1347418504@nixpkgs.nixlore.dev>
In-Reply-To: <206407@nixpkgs.nixlore.dev>
References: <206407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206407#pullrequestreview-1347418504
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As I posted in https://github.com/NixOS/nixpkgs/issues/216285, I noticed a lot of duplication across similar PRs.

Try to create a `buildDotnetTool` abstraction, that uses `buildDotnetModule` and sets all the common stuff (ie. `configurePhase`, `buildPhase`, `executables`, etc.) in one place. You can place it in `pkgs/build-support/dotnet/bulid-dotnet-tool` for example.

I wouldn't want to merge these dotnet tool PRs in the current state, due to the mentioned duplication, it would be hard to maintain.

I would also prefer it if the package was built from source, have you tried it?
