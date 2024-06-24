From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnet package fetching experience
Date: Mon, 24 Jun 2024 19:56:15 +0000
Message-ID: <179136.c2187300281@nixpkgs.nixlore.dev>
In-Reply-To: <179136@nixpkgs.nixlore.dev>
References: <179136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179136#issuecomment-2187300281
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All of that was before it was fixed and properly documented—I think 23.11

But I came after 23.11 and still struggled. For instance:

```
$ nix-build -A fetch-deps
error: getting status of '/home/lost/Queen.NixOS/cloud/default.nix': No such file or directory
```

Well guess what? Nowhere do wiki or docs say you have to put your `buildDotnetModule` in a `default.nix`. Guess what number 2? In `nixpkgs` repository majority of the primary package files are instead called `package.nix`, including the one I hoped to use as example: https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/je/jellyfin . So if you are following their convention (which I did), the current suggestion in the wiki is basically broken.

Again, you are not listening. If you _carefully_ set up `fetch-deps` it _may_ work. But that's not the point. The point is that you don't need to _carefully_ set up `nuget-to-nix`. It works well straight away.

P.S. Also, naming the deps file `nuget-deps.nix` would help spot .NET projects in nixpkgs, which would be very helpful for discovery.
