From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] QCElemental: init at 0.20.0
Date: Tue, 25 May 2021 13:11:39 +0000
Message-ID: <124375.rc638773152@nixpkgs.nixlore.dev>
In-Reply-To: <124375.rc638765609@nixpkgs.nixlore.dev>
References: <124375@nixpkgs.nixlore.dev> <124375.rc638765609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124375#discussion_r638773152
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qcengine/default.nix b/pkgs/development/python-modules/qcengine/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +} :
> +
> +buildPythonPackage rec {
> +  pname = "qcelemental";
> +  version = "0.19.0";
> +
> +  checkInputs = [ pytestrunner pytestcov pytest ];
> +  propagatedBuildInputs = [ numpy pydantic pint networkx cacert ];

Older versions required it, as they downloaded molecular structures and constants from the web. The current versions apparently does not require it anymore. I've removed it.
