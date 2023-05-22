From: "evilmav" <evilmav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.qcodes: init at 0.38.1 and added dependencies
Date: Mon, 22 May 2023 15:31:55 +0000
Message-ID: <231548.rc1200680325@nixpkgs.nixlore.dev>
In-Reply-To: <231548.rc1198315510@nixpkgs.nixlore.dev>
References: <231548@nixpkgs.nixlore.dev> <231548.rc1198315510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231548#discussion_r1200680325
X-GitHub-Login: evilmav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix b/pkgs/development/python-modules/qcodes-contrib-drivers/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +, pytestCheckHook
> +, pytest-mock
> +, pyvisa-sim
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "qcodes-contrib-drivers";
> +  version = "0.19.0rc2";

Downgrading to 0.18.0, disabling the unit test incompatible with the current `qcodes` till the next release (the issue seems to only affect the tests if I see correctly)
