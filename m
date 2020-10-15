From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flake8-future-import: fix build
Date: Thu, 15 Oct 2020 12:39:19 +0000
Message-ID: <100533.c709291285@nixpkgs.nixlore.dev>
In-Reply-To: <100533@nixpkgs.nixlore.dev>
References: <100533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100533#issuecomment-709291285
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied.

On Wed, Oct 14, 2020 at 10:16:10PM -0700, Jon wrote:
> @jonringer commented on this pull request.
> 
> 
> 
> > @@ -20,7 +20,7 @@ buildPythonPackage rec {
>    # Upstream disables this test case naturally on python 3, but it also fails
>    # inside NixPkgs for python 2. Since it's going to be deleted, we just skip it
>    # on py2 as well.
> -  patches = lib.optionals isPy27 [ ./skip-test.patch ];
> +  patches = lib.optionals isPy38 [ ./fix-annotations-version.patch ] ++ lib.optionals isPy27 [ ./skip-test.patch ];
> 
> getting kind of long
> ```suggestion
>   patches = lib.optionals isPy38 [ ./fix-annotations-version.patch ]
>     ++ lib.optionals isPy27 [ ./skip-test.patch ];
> ```
> 
> -- 
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/100533#pullrequestreview-508942345
