From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: omnisharp can't find libhostfxr.so
Date: Fri, 01 Apr 2022 08:26:26 +0000
Message-ID: <166543.c1085595981@nixpkgs.nixlore.dev>
In-Reply-To: <166543@nixpkgs.nixlore.dev>
References: <166543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166543#issuecomment-1085595981
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the cause for this issue on my machine. I was using `pkgs.dotnetCorePackages.combinePackages`. When I change it to use use only one SDK, omnisharp will work again:
```diff
- dotnet-combined = with pkgs.dotnetCorePackages;
-   combinePackages [ sdk_6_0 ];
+ dotnet-combined = pkgs.dotnetCorePackages.sdk_6_0;
```

This works for my use-case since I only have one SDK installed at the moment. It's not optimal, though and it was working previously at some point.
