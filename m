From: "Rampoina" <Rampoina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenHV (OpenRA based real-time strategy game)
Date: Sun, 02 Apr 2023 11:42:08 +0000
Message-ID: <189615.c1493308429@nixpkgs.nixlore.dev>
In-Reply-To: <189615@nixpkgs.nixlore.dev>
References: <189615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189615#issuecomment-1493308429
X-GitHub-Login: Rampoina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a heads up for anybody that wants to try packaging this before they hit the same roadblocks I did:

- The existing OpenRA package relies on old engine versions and does things that don't work on the current engines (the thirdparty directory doesn't exist for example)
- OpenHV uses dotnet which downloads NuGet packages as part of the build, probably the way to go is to use `buildDotnetModule`
- There's a [PR](https://github.com/NixOS/nixpkgs/pull/220888) for OpenRA that builds newer engines with ` buildDotnetModule`
