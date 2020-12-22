From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sundials: 5.3.0 -> 5.6.1
Date: Tue, 22 Dec 2020 18:39:53 +0000
Message-ID: <107286.c749711627@nixpkgs.nixlore.dev>
In-Reply-To: <107286@nixpkgs.nixlore.dev>
References: <107286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107286#issuecomment-749711627
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 107286` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> 1 package marked as broken and skipped:
> 4 packages failed to build:
> 
>     * octaveFull
> 
>     * python37Packages.scikits-odes
> 
>     * python38Packages.scikits-odes
> 
>     * python39Packages.scikits-odes
> 
> 
> 4 packages built:
> 
>     * gama
> 
>     * minc_widgets
> 
>     * octave
> 
>     * sundials

Thanks for the report @rb2k. Interesting `octaveFull` doesn't build but `octave` does. Maybe @graham33 could please verify that it's not due to this patch? I suspect something qt related on makes `octaveFull` fail to build on Darwin.

Also, I'd like to know if adding a cmake flag `BUILD_SHARED_LIBS` for sundials (on Darwin) helps scikit-odes for instance build with this update.
