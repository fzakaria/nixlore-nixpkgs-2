From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: init 7.0
Date: Thu, 18 Aug 2022 20:16:48 +0000
Message-ID: <187133.c1219918011@nixpkgs.nixlore.dev>
In-Reply-To: <187133@nixpkgs.nixlore.dev>
References: <187133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187133#issuecomment-1219918011
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Yeah, I found them, but decided not to include them. They are mostly used for cross AOT compilation I think - they arent included, when for example building a package for another RID. I therefore decided that they aren't needed and baloon the nix store too much.
> 
> The ones I was on the fence about were the following:
> - `Microsoft.NETCore.App.Runtime.Mono.LLVM.AOT.*`
> - `Microsoft.NETCore.App.Runtime.Mono.LLVM.*`
> - `runtime.*.Microsoft.NETCore.ILAsm`
> - `runtime.*.Microsoft.NETCore.ILDAsm`
> - `runtime.*.runtime.native.System.IO.Ports`
> 
> Since they don't really have anything to do with cross compilation.

I dont think AOT is used in any packages in nixpkgs, so I dont think they are needed. Same with mono packages.

Keep in mind that I only excluded them due to disk space concerns - if we prefer to be safer and dont worry about storage used, we  can include them. 

We can also for example wait until their exclusion starts causing problems when updating. Maybe someone else can chime in here - @IvarWithoutBones ?
