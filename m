From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.werkzeug,python3Packages.aiohttp,python3Packages.async-upnp-client: fix build; pythonPackages.urllib3: disable failing test
Date: Tue, 09 Mar 2021 16:53:19 +0000
Message-ID: <115564.rc590545118@nixpkgs.nixlore.dev>
In-Reply-To: <115564.patch.38b8f9eb2427@nixpkgs.nixlore.dev>
References: <115564@nixpkgs.nixlore.dev> <115564.patch.38b8f9eb2427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115564#discussion_r590545118
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8522,7 +8526,13 @@ in {
>  
>    webthing = callPackage ../development/python-modules/webthing { };
>  
> -  werkzeug = callPackage ../development/python-modules/werkzeug { };
> +  werkzeug = callPackage ../development/python-modules/werkzeug {
> +    pytestCheckHook = self.pytestCheckHook.override { pytest = self.pytest_6_1; };
> +    pytest-timeout = self.pytest-timeout.override {
> +      pytest = self.pytest_6_1;

pytest plugins/extensions should not propagate pytest, see c44ae94eab1bcf4dbef5405800fc597d0b4f78dd
