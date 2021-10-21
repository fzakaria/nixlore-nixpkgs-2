From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {btcpayserver,nbxplorer}: use buildDotnetModule
Date: Thu, 21 Oct 2021 18:16:23 +0000
Message-ID: <142218.c948883486@nixpkgs.nixlore.dev>
In-Reply-To: <142218@nixpkgs.nixlore.dev>
References: <142218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142218#issuecomment-948883486
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Change commit buildDotnetModule: properly interpret ... to erikarvstedt@06c962b.

Why are you changing `lib.escapeShellArgs`? Seeing how these contain values to upstream paths, I am fairly sure we want to use this. This was also pointed out in the initial `buildDotnetModule` PR's review.

> Revert the use of buildType in btcpayserver. altcoinSupport requires passing the build configuration to dotnet restore, but this command doesn't accept argument --configuration.
The alternative of passing /p:Configuration="$buildType" to dotnet restore doesn't work because it fails for buildType = "Release".

...Huh, i thought `dotnet restore` ignored that property when you set it in `dotnetFlags`. My bad, I've reverted the change.
