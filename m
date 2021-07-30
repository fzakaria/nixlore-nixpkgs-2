From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: omnisharp-roslyn cannot find Microsoft.Common.props
Date: Fri, 30 Jul 2021 15:55:42 +0000
Message-ID: <126477.c889986209@nixpkgs.nixlore.dev>
In-Reply-To: <126477@nixpkgs.nixlore.dev>
References: <126477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126477#issuecomment-889986209
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be fine with using `pkgs.dotnet-sdk` as the default as long as it's possible to easily replace it either via arguments or by adding a different dotnet sdk to `PATH`. I'm not even sure why using `--prefix` prevents omnisharp to find my own dotnet installation.
Ideally, both of those options would be possible without needing to rebuild `omnisharp-roslyn`.

I've just found this https://github.com/dotnet/roslyn/issues/53906#issuecomment-875774866 regarding the NuGet error.
We might just have to update the `NuGet.Frameworks` nuget package to fix the error.
It seems to currently be at 5.7.0-rtm.6710: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/msbuild/deps.nix#L418
I tried updating that file but the script is complaining about a missing `NuGet.config`:
```
❯ ./create-deps.sh
{ fetchurl }: [
failed to load external entity "NuGet.config"
find: ‘.packages’: No such file or directory
find: ‘fake-home/.nuget/packages’: No such file or directory
```
