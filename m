From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.38.2 -> 1.39.1
Date: Tue, 16 Aug 2022 14:05:24 +0000
Message-ID: <182409.c1216685584@nixpkgs.nixlore.dev>
In-Reply-To: <182409@nixpkgs.nixlore.dev>
References: <182409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182409#issuecomment-1216685584
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, I'm sorry, I didn't read very carefully. With your `omnisharp.json` I get the same output as you. tada
> 
> What if we make it set DOTNET_ROOT to:
> 
> 1. DOTNET_ROOT if already set
> 2. `$(dirname $(type -P dotnet))/..` if available
> 3. `${sdk_6_0}`
> 
> Or perhaps the dotnet sdk derivation should be setting DOTNET_ROOT itself? I'm not totally sure of the consequences of doing that.

I believe doing that type of logic with `makeWrapper` would prove to be a bit difficult, I think an easier way would be to just make `DOTNET_ROOT` default to `sdk_6_0` if not set and users can set `DOTNET_ROOT` on their profile to whatever they wish to use the combinations of sdks they desire
