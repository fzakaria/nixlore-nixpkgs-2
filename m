From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: init 7.0
Date: Thu, 18 Aug 2022 21:58:24 +0000
Message-ID: <187133.c1220010776@nixpkgs.nixlore.dev>
In-Reply-To: <187133@nixpkgs.nixlore.dev>
References: <187133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187133#issuecomment-1220010776
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I dont think AOT is used in any packages in nixpkgs, so I dont think they are needed. Same with mono packages.
> > Keep in mind that I only excluded them due to disk space concerns - if we prefer to be safer and dont worry about storage used, we can include them.
> > We can also for example wait until their exclusion starts causing problems when updating. Maybe someone else can chime in here - @IvarWithoutBones ?
> 
> I do think disk usage is a valid concern here, although IMO saving ourselves from future issues is preferable as much as possible. Ive never encountered the `Microsoft.NETCore.App.Runtime.Mono.*` packages before though, seeing how nuget.org claims they're both ~50MB each i think we shouldnt add them.
> 
> The others are just a few KB each though, Id say its definitely worth adding them. They're currently unused (AFAIK), but that might change in the future.
> 
> Itd be nice if we could only propagate SDK deps if a project actually requests them, although im not sure thats possible without IFD.

On further inspection I've discovered the `runtime.*.Microsoft.NETCore.ILAsm` is a runtime dependency of `Microsoft.NETCore.ILAsm`.
It is the same case for `runtime.*.runtime.*.Microsoft.NETCore.ILDasm` and `runtime.*.runtime.native.System.IO.Ports` (dependencies of `Microsoft.NETCore.ILDasm` and `System.IO.Ports` respectively).

So I believe we have all runtime packages except the mono ones.
