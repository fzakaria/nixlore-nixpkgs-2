From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cassandra-driver: fix build by packaging new dependencies
Date: Thu, 26 Nov 2020 23:17:00 +0000
Message-ID: <100989.rc531250601@nixpkgs.nixlore.dev>
In-Reply-To: <100989.patch.14b0dfd2fc09@nixpkgs.nixlore.dev>
References: <100989@nixpkgs.nixlore.dev> <100989.patch.14b0dfd2fc09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100989#discussion_r531250601
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gremlinpython/default.nix b/pkgs/development/python-modules/gremlinpython/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  nativeBuildInputs = [ pytestrunner ];  # simply to placate requirements
> +  propagatedBuildInputs = [ six isodate tornado aenum ];
> +
> +  checkInputs = [ pytestCheckHook pyhamcrest radish-bdd mock ];
> +  # disable custom pytest report generation
> +  preCheck = "substituteInPlace setup.cfg --replace 'addopts' '#addopts'";
> +  # many tests expect a running tinkerpop server
> +  pytestFlagsArray = [

```suggestion
  checkInputs = [ pytestCheckHook pyhamcrest radish-bdd mock ];

  # disable custom pytest report generation
  preCheck = "substituteInPlace setup.cfg --replace 'addopts' '#addopts'";

  # many tests expect a running tinkerpop server
  pytestFlagsArray = [
```
