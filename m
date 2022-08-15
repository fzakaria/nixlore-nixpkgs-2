From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] omnisharp-roslyn: 1.38.2 -> 1.39.1
Date: Mon, 15 Aug 2022 20:04:52 +0000
Message-ID: <182409.c1215734148@nixpkgs.nixlore.dev>
In-Reply-To: <182409@nixpkgs.nixlore.dev>
References: <182409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182409#issuecomment-1215734148
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Correct, it cannot because it uses DOTNET_ROOT to find the .NET SDK itself
> 
> Are you sure about that? Because just setting DOTNET_ROOT isn't enough for it to find the SDK, and when I do add an sdk to PATH it finds the correct one.
> 
> Unfortunately none of the older SDKs work with omnisharp. Is there some way I can get access to the derivations for sdk 7?

For the DOTNET_ROOT part, I assume it works like that because of what the logs say as well as what I read from the source code. It seems to use the dotnet in the PATH as a last resort in case it can't find anything in DOTNET_ROOT.

As for the .NET 7 SDK derivation, you can use the following overlay for it: https://gist.github.com/GGG-KILLER/8431c8fc9b0e57934c83990e5c922b8b
