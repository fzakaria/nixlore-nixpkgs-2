From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.qtfeedback: init at unstable-2018-09-03
Date: Mon, 10 May 2021 18:05:58 +0000
Message-ID: <121934.rc629565852@nixpkgs.nixlore.dev>
In-Reply-To: <121934.rc628083242@nixpkgs.nixlore.dev>
References: <121934@nixpkgs.nixlore.dev> <121934.rc628083242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121934#discussion_r629565852
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtfeedback/default.nix b/pkgs/development/libraries/qtfeedback/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    perl
> +    qmake
> +  ];
> +
> +  preConfigure = ''
> +    perl ${qtbase.dev}/bin/syncqt.pl -version ${lib.getVersion qtbase}

> `qmakeFlags = [ "CONFIG+=git_build" ];` works better for us because that doesn't need `leaveDotGit = true`. I've tested this PR on top of #118904, modified to set `git_build` instead of calling syncqt manually, and it compiled fine. I think we should go that way instead when #118904 finds its way into master.

I had tried is with ` git init` in `postPatch` and that also worked on top of #118904, but your approach is better. I've rebased the PR on staging.
