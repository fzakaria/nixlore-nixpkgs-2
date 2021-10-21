From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {btcpayserver,nbxplorer}: use buildDotnetModule
Date: Thu, 21 Oct 2021 13:47:46 +0000
Message-ID: <142218.c948635392@nixpkgs.nixlore.dev>
In-Reply-To: <142218@nixpkgs.nixlore.dev>
References: <142218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142218#issuecomment-948635392
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Fixed branch](https://github.com/erikarvstedt/nixpkgs/commits/use/nbxporer-buildDotnetModule-ea).
- Change commit `buildDotnetModule: properly interpret ...` to https://github.com/erikarvstedt/nixpkgs/commit/2e849d3113b73d8f4fa687f36a6747628d26650c.
- Use `dotnet-runtime = dotnetCorePackages.aspnetcore_3_1;`, as suggested by @prusnak
- Revert the use of `buildType` in `btcpayserver`. `altcoinSupport` requires passing the build configuration to `dotnet restore`, but this command doesn't accept argument `--configuration`.
  The alternative of passing `/p:Configuration="$buildType"` to `dotnet restore` doesn't work because it fails for `buildType = "Release"`.
