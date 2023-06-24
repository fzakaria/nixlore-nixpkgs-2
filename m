From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet-sdk: 6.0.410 -> 6.0.411, dotnet-sdk_7: 7.0.304 -> 7.0.305
Date: Sat, 24 Jun 2023 08:22:27 +0000
Message-ID: <239426.c1605308071@nixpkgs.nixlore.dev>
In-Reply-To: <239426@nixpkgs.nixlore.dev>
References: <239426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239426#issuecomment-1605308071
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Overall fetch-deps for a package should only be called when that specific package is updated and it's dependencies change, so I don't see much value in a script to globally run fetch-deps for all packages.
> 
> It's useful for testing changes to fetch-deps. As far as I know there's nothing ensuring that fetch-deps can still generate working deps for all packages. It's definitely broken things in the past.

Hmm, that's true. Such a script would technically also be useful when making changes to `fetch-deps` that require dependency regeneration. But I wouldn't want to encourage that, since the output of `fetch-deps` is pretty stable now :)

I think the helper you mentioned would be best implemented as a test in `pkgs/test/dotnet/default.nix`. That way we can run it when we change `nuget-to-nix`, to verify nothing breaks.
Also new contributors will probably discover it better than some ad-hoc script.
