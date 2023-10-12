From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openutau: pull in bump for avalonia to fix crashes
Date: Thu, 12 Oct 2023 19:42:57 +0000
Message-ID: <254538.rc1357319704@nixpkgs.nixlore.dev>
In-Reply-To: <254538.rc1357310069@nixpkgs.nixlore.dev>
References: <254538@nixpkgs.nixlore.dev> <254538.rc1357310069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254538#discussion_r1357319704
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/openutau/default.nix b/pkgs/applications/audio/openutau/default.nix
> @@ -47,8 +61,8 @@ buildDotnetModule rec {
>    # needed until upstream bumps to dotnet 7
>    postPatch = ''
>      substituteInPlace OpenUtau/OpenUtau.csproj OpenUtau.Test/OpenUtau.Test.csproj --replace \
> -      "<TargetFramework>net6.0</TargetFramework>" \
> -      "<TargetFramework>net7.0</TargetFramework>"
> +      '<TargetFramework>net6.0</TargetFramework>' \
> +      '<TargetFramework>net7.0</TargetFramework>'

That's a good question. I don't remember changing that...

But I'm surprised I used double quotes initially anyway, since I prefer single quotes in bash for any strings that don't need variable or command substitution, so I assume I probably instinctively made it as a drive-by change while looking at the file?

I can revert that change if preferred
