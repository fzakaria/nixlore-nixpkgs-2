From: "YoshiRulz" <YoshiRulz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet package fetching experience
Date: Mon, 24 Jun 2024 20:18:30 +0000
Message-ID: <179136.c2187333541@nixpkgs.nixlore.dev>
In-Reply-To: <179136@nixpkgs.nixlore.dev>
References: <179136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179136#issuecomment-2187333541
X-GitHub-Login: YoshiRulz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> $ nix-build -A fetch-deps
> error: getting status of '/home/lost/Queen.NixOS/cloud/default.nix': No such file or directory
> ```
> 
> Well guess what? Nowhere do wiki or docs say you have to put your `buildDotnetModule` in a `default.nix`. Guess what number 2? In `nixpkgs` repository majority of the primary package files are instead called `package.nix`. So if you are following their convention (which I did), the current suggestion in the wiki is basically broken.

That error message isn't from anything .NET-related though, it's from the Nix CLI. The .NET section of the manual makes the (IMO fair) assumption that you're familiar with these more fundamental concepts: Nixpkgs' by-name is its own convention which doesn't affect development outside of Nixpkgs. If you wanted to keep the filename then you'd need to pass `-f package.nix`.

Perhaps the docs for packaging .NET apps could be made clearer for those not already well-versed in Nix, but I don't think going back to manual `nuget-to-nix` invocation would be an improvement on the whole.
