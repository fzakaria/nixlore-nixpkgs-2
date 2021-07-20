From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Upgrade pudb
Date: Tue, 20 Jul 2021 20:35:59 +0000
Message-ID: <130842.rc673473924@nixpkgs.nixlore.dev>
In-Reply-To: <130842.patch.f248a988baa3@nixpkgs.nixlore.dev>
References: <130842@nixpkgs.nixlore.dev> <130842.patch.f248a988baa3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130842#discussion_r673473924
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jedi/default.nix b/pkgs/development/python-modules/jedi/default.nix
> @@ -22,9 +24,12 @@ buildPythonPackage rec {
>      LC_ALL="en_US.UTF-8" py.test test
>    '';
>  
> -  # tox required for tests: https://github.com/davidhalter/jedi/issues/808
> +  # A few tests failed because of having to access home directory.
> +  # Therefore disable the tests for now.

Please try:

```
preCheck = ''
  export HOME=$TMPDIR
'';
``
