From: "addict3d" <addict3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.diagrams: init at 0.17.0
Date: Mon, 26 Oct 2020 20:14:20 +0000
Message-ID: <101533.c716796758@nixpkgs.nixlore.dev>
In-Reply-To: <101533@nixpkgs.nixlore.dev>
References: <101533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101533#issuecomment-716796758
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I will take a look at it.

On Sun, Oct 25, 2020, 11:13 AM Martin Weinelt <notifications@github.com>
wrote:

> *@mweinelt* requested changes on this pull request.
>
> That looks pretty good already.
>
> It is customary for python packages to get the checkPhase running.
> Currently no tests are being found, even though upstream has tests. This is
> because the PyPi Package doesn't include any.
>
> ----------------------------------------------------------------------
> Ran 0 tests in 0.001s
>
> Also the default checkPhase might not work for this package. To find out
> how the test suite is run it is usually helpful to check how their CI is
> set up.
>
>
> https://github.com/mingrammer/diagrams/blob/master/.github/workflows/test.yml#L35
>
> Please try and get the tests running.
> ------------------------------
>
> In pkgs/development/python-modules/diagrams/default.nix
> <https://github.com/NixOS/nixpkgs/pull/101533#discussion_r511609050>:
>
> > @@ -0,0 +1,68 @@
> +{ lib
> +, fetchFromGitHub
> +, buildPythonPackage
> +, fetchPypi
> +, isPy3k
> +, graphviz
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "diagrams";
> +  version = "0.17.0";
> +  disabled = ! isPy3k;
> +
> +  # TODO consider packaging from Github: https://github.com/mingrammer/diagrams
>
> This should be easy. Use fetchFromGitHub instead of fetchPypi and set format
> = "pyproject";. I assume we would then have the tests/ directory.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/101533#pullrequestreview-516368396>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAAMAS4NKIHC3VS6HL72ADLSMQ6A3ANCNFSM4S5MGCDQ>
> .
>
