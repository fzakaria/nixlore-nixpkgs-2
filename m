From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: omnisharp can't find libhostfxr.so
Date: Mon, 18 Apr 2022 12:18:39 +0000
Message-ID: <166543.c1101355187@nixpkgs.nixlore.dev>
In-Reply-To: <166543@nixpkgs.nixlore.dev>
References: <166543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166543#issuecomment-1101355187
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've been seeing that same error thrown on my end as well.
> 
> Went ahead and bumped the dotnet core packages, and that doesn't seem to change the result (tested sdk 6.0.202):
> ```
> $ strings /nix/store/nm4zfzbx0c48vbg4sr4qx92fpqx4ysmi-dotnet-sdk-6.0.202/sdk/6.0.202/System.Configuration.ConfigurationManager.dll | grep System.Configuration,
> WSystem.Configuration, Version=4.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a
> ```
> 
> Interestingly, sdk 7.0.100-preview.3.22179.4 also showed 4.0.0.0:
> ```
> $ strings /nix/store/zad8f78611z3c2znmsqrsavbc4xjbs2m-dotnet-sdk-7.0.100-preview.3.22179.4/sdk/7.0.100-preview.3.22179.4/System.Configuration.ConfigurationManager.dll | grep System.Configuration,
> WSystem.Configuration, Version=4.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a
> ```
> 
> (Will be PRing the updates, and addition of 7.0, momentarily)
> EDIT: Won't be PRing the updates yet, breaks a number of packages currently. Will PR the addition of 7.0 though

Seems like the omnisharp-roslyn package incorretly refernces this dll. It seems like a problem with the upstream repo, not the nix packaging.

Btw, I made a PR with the dotnet 6 bump here: https://github.com/NixOS/nixpkgs/pull/168486
