From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brave: add update script
Date: Thu, 31 Dec 2020 15:08:04 +0000
Message-ID: <108029.c752983979@nixpkgs.nixlore.dev>
In-Reply-To: <108029@nixpkgs.nixlore.dev>
References: <108029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108029#issuecomment-752983979
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> fleshed out my suggestion:
> 
> ```nix
>   doInstallCheck = true;
>   installCheckPhase = ''
>     # call directly because upstream wrapper suppresses errors
>     $out/opt/brave.com/brave/brave --version
>   '';
> ```
> 
> If you intentionally mess up the rpath:
> 
> ```
> /nix/store/z378c0l156zyvj91fq3d79rr30xsb91n-brave-1.18.77/opt/brave.com/brave/brave: error while loading shared libraries: libgtk-3.so.0: cannot open shared object file: No such file or directory
> ```
> 
> Otherwise, it passes

Sounds good! Could you open a PR for this?
