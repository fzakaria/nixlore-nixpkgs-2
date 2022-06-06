From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anime-downloader: init at 5.0.14
Date: Mon, 06 Jun 2022 20:23:53 +0000
Message-ID: <176331.rc890527460@nixpkgs.nixlore.dev>
In-Reply-To: <176331.rc890455875@nixpkgs.nixlore.dev>
References: <176331@nixpkgs.nixlore.dev> <176331.rc890455875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176331#discussion_r890527460
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/anime-downloader/default.nix b/pkgs/applications/video/anime-downloader/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    pyqt5
> +    requests
> +    requests-cache
> +    selenium
> +    tabulate
> +  ];
> +
> +  doCheck = false;

I must fix some things. :disappointed:

By doing checks i got this:
```sh
error: builder for '/nix/store/28cw3finqanlb9gjl55gnl3vvyqnsjd0-anime-downloader-5.0.14.drv' failed with exit code 1;
       last 10 log lines:
       >     mkdir(name, mode)
       > PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
       >
       >
       > ----------------------------------------------------------------------
       > Ran 1 test in 0.000s
       >
       > FAILED (errors=1)
       > Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
       > error: Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
       For full logs, run 'nix log /nix/store/28cw3finqanlb9gjl55gnl3vvyqnsjd0-anime-downloader-5.0.14.drv'.
```
I could get around it by adding this line:
```nix
{
  preCheck = ''
    export HOME=$PWD/home
  '';
}
```
But then I got this error (which is probably why `anime gui` wasn't working):
```sh
error: builder for '/nix/store/kmc61n5gyhjg8vc3xwvw2wbkwg6s3fsh-anime-downloader-5.0.14.drv' failed with exit code 134;
       last 10 log lines:
       > writing requirements to anime_downloader.egg-info/requires.txt
       > writing top-level names to anime_downloader.egg-info/top_level.txt
       > reading manifest file 'anime_downloader.egg-info/SOURCES.txt'
       > adding license file 'LICENSE'
       > writing manifest file 'anime_downloader.egg-info/SOURCES.txt'
       > running build_ext
       > qt.qpa.plugin: Could not find the Qt platform plugin "xcb" in ""
       > This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
       >
       > /nix/store/fsskcsd0pbnlsw8j63w1ninbdcg82lb5-setuptools-check-hook/nix-support/setup-hook: line 4:   388 Aborted                 (core dumped) /nix/store/553d7c4xcwp9j1a1gb9cb1s9ry3x1pi9-python3-3.9.13/bin/python3.9 nix_run_setup test
       For full logs, run 'nix log /nix/store/kmc61n5gyhjg8vc3xwvw2wbkwg6s3fsh-anime-downloader-5.0.14.drv'.
```
So for now I need a way to "wrap" QT paths inside the package I guess...
