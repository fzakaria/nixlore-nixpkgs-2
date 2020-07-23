From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.etelemetry: unbreak
Date: Thu, 23 Jul 2020 00:39:17 +0000
Message-ID: <93685.rc459159227@nixpkgs.nixlore.dev>
In-Reply-To: <93685.patch.14feaae6fb78@nixpkgs.nixlore.dev>
References: <93685@nixpkgs.nixlore.dev> <93685.patch.14feaae6fb78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93685#discussion_r459159227
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ci-py/default.nix b/pkgs/development/python-modules/ci-py/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  disabled = isPy27;
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "12ax07n81vxbyayhwzi1q6x7gfmwmvrvwm1n4ii6qa6fqlp9pzj7";
> +  };
> +
> +  checkInputs = [ pytest pytestrunner pytestCheckHook ];

pytestrunner needs to be a nativeBuildInputs because it is a setup requires https://github.com/grantmcconnaughey/ci.py/blob/master/setup.py#L10. Very annoying that this has proliferated throughout the python ecosystem
