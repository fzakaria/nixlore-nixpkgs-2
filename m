From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet package fetching experience
Date: Mon, 24 Jun 2024 20:23:24 +0000
Message-ID: <179136.c2187340713@nixpkgs.nixlore.dev>
In-Reply-To: <179136@nixpkgs.nixlore.dev>
References: <179136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179136#issuecomment-2187340713
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The point is that you don't need to _carefully_ set up `nuget-to-nix`. It works well straight away.

In any case my frustration at the time was due to the mismatch between documentation and code behaviour, _not_ the fact that you have to be careful in the steps. (Pretty much everything in nixpkgs requires careful attention to the steps :upside_down_face:) . I tried `nuget-to-nix` at the time (with my best effort, having zero knowledge) and ended up with the same error; though obviously it was user error, it's certainly not a foolproof script that "just works".

Also, I should note, `fetch-deps` uses `dotnet restore` + `nuget-to-nix` anyway:
https://github.com/NixOS/nixpkgs/blob/b5447275d2d3314e85880357f9ea4828c7070610/pkgs/build-support/dotnet/build-dotnet-module/default.nix#L303-L326

So as was said, `fetch-deps` is a more automated way to achieve the same end result.
