From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: FsAutoComplete
Date: Tue, 21 Jun 2022 13:50:04 +0000
Message-ID: <178386.c1161776321@nixpkgs.nixlore.dev>
In-Reply-To: <178386@nixpkgs.nixlore.dev>
References: <178386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178386#issuecomment-1161776321
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However this also fails at:

That's because you need to fetch the nuget packages in advance, and pin them in a `deps.nix` file. See for example `buildDotnetModule`'s `passthru.fetch-deps` script: https://github.com/NixOS/nixpkgs/blob/d6cc5370a20d086397bf8e80ad5ece64af563761/pkgs/build-support/dotnet/build-dotnet-module/default.nix#L111
The process is effectively running `dotnet restore`, which you would need to replace with `dotnet tool restore` (https://docs.microsoft.com/en-us/dotnet/core/tools/dotnet-tool-restore), and then running `nuget-to-nix` on the nupkg directory it produces. Based on the documentation I just linked it doesn't look like `dotnet tool restore` has a `--packages` option to set the directory to install said nupkgs to like `dotnet restore` does though, not sure where they get pushed.

I think the best solution here would be proper packaging of dotnet tools, something along the lines of `buildDotnetTool`. It could reuse some behaviour from `buildDotnetModule` with the existing `make-nuget-{deps,source}` derivations. Those should take care of creating a nuget source with which you could run `dotnet tool install` in the sandbox, so that we can create a `dotnetTools.paket` package or something along those lines. Those packages could have a setup hook which makes the tool available to the `dotnet` binary so that every derivation which wants to use it can just drop it in `nativeBuildInputs`.

Also see this: https://github.com/NixOS/nixpkgs/blob/d6cc5370a20d086397bf8e80ad5ece64af563761/pkgs/build-support/writers/default.nix#L305 Some existing F# integration. Not sure how relevant that is as im not too familair with F#.
