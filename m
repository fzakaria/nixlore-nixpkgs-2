From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use buildDotnetModule for .NET packages
Date: Fri, 25 Nov 2022 00:02:35 +0000
Message-ID: <146257.c1326900026@nixpkgs.nixlore.dev>
In-Reply-To: <146257@nixpkgs.nixlore.dev>
References: <146257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146257#issuecomment-1326900026
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`msbuild` should probably be removed from this list. From what I tried to refactor it, there's not much point, since it doesn't use .NET Core at any point for building, only for some small dependencies.

We can't really use the `nuget-to-nix` script in there without big changes to the script (since packages are retrieved by a custom `msbuild` invocation, not `dotnet`), and every build step would need overriding anyways.
