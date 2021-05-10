From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.qtfeedback: init at unstable-2018-09-03
Date: Mon, 10 May 2021 17:13:38 +0000
Message-ID: <121934.rc629532579@nixpkgs.nixlore.dev>
In-Reply-To: <121934.rc628083242@nixpkgs.nixlore.dev>
References: <121934@nixpkgs.nixlore.dev> <121934.rc628083242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121934#discussion_r629532579
X-GitHub-Login: OPNA2608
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

You're right, it was meant as more of a "this is the Qt-intended way of setting it". Should've focused more on what I was writing. :sweat:

`.git` presence sets `git_build` CONFIG value: https://github.com/qt/qtbase/blob/9db7cc79a26ced4997277b5c206ca15949133240/mkspecs/features/qt_build_paths.prf#L21-L22
If `git_build` is set, the `syncqt` will be prepared to automatically generate headers: https://github.com/qt/qtbase/blob/9db7cc79a26ced4997277b5c206ca15949133240/mkspecs/features/qt_module_headers.prf#L14-L15

`qmakeFlags = [ "CONFIG+=git_build" ];` works better for us because that doesn't need `leaveDotGit = true`. I've tested this PR on top of #118904, modified to set `git_build` instead of calling syncqt manually, and it compiled fine. I think we should go that way instead when #118904 finds its way into master.
