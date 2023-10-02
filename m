From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] davinci-resolve: 18.5.1 -> 18.6.2; add studio variant; various improvements
Date: Mon, 02 Oct 2023 15:32:49 +0000
Message-ID: <255577.c1743242702@nixpkgs.nixlore.dev>
In-Reply-To: <255577@nixpkgs.nixlore.dev>
References: <255577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255577#issuecomment-1743242702
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PAI5REECHO The “Cannot mix incompatible Qt library (5.15.10) with this library (5.15.2)” is surprising since I don’t get that at all. Can you try:

- Removing (or moving out of the way) the whole `~/.local/share/DaVinciResolve` dir? Perhaps it has some bad state Resolve has internally.
- If you’re running NixOS 23.05, try cherry-picking all the commits (or otherwise applying) onto 23.05 (or really whatever your current nixpkgs commit is) and building atop that instead? Perhaps there is an issue with the semi-impure GPU drivers in `/run/opengl-driver`.
