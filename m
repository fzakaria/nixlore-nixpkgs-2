From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: omnisharp-roslyn cannot find Microsoft.Common.props
Date: Fri, 30 Jul 2021 13:56:08 +0000
Message-ID: <126477.c889910009@nixpkgs.nixlore.dev>
In-Reply-To: <126477@nixpkgs.nixlore.dev>
References: <126477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126477#issuecomment-889910009
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think msbuild is supposed to find the reference assemblies from installed dotnet SDKs.
Makes sense to not bundle all assemblies with msbuild if only some versions are used.

But I also don't understand how it's trying to find those files and how omnisharp might interfere with that.
There are just much weird behaviour and so many options, I'm utterly confused by the entire thing.

I think to avoid having to override `omnisharp-roslyn` we should remove the `--prefix PATH : ${dotnet-sdk}/bin \` part.
This allows us to remove the entire `dotnet-sdk` dependency, which is good since it might not even be the version users need and would just bloat the nix store.
