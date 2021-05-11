From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Tue, 11 May 2021 20:02:49 +0000
Message-ID: <116365.rc630499975@nixpkgs.nixlore.dev>
In-Reply-To: <116365.rc623369948@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev> <116365.rc623369948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#discussion_r630499975
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/singular/default.nix b/pkgs/applications/science/math/singular/default.nix
> @@ -1,57 +1,96 @@
> [...]
> +    # export-ignore" and "/doc/ export-ignore" so some directories are
> +    # not included in the tarball downloaded by fetchzip. setting
> +    # fetchSubmodules works around this by using fetchgit instead of
> +    # fetchzip.
> +    fetchSubmodules = true;
>    };
>  
> +  patches = [

Going above and beyond, as always :)

I do have access to [the community build box](https://github.com/nix-community/aarch64-build-box). My time for tinkering on open source things is unfortunately limited recently (it's always a question of priorities of course, but other things rank higher for me right now). I could run some tests for you, but digging into the hanging issue would probably require quite some time in the debugger.

Maybe upstream would already appreciate a report of the issue.  They might consider applying the "disable vspace" workaround, even if they don't want to invest much time into aarch64 support.
