From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Thu, 03 Dec 2020 08:11:50 +0000
Message-ID: <105709.rc534881583@nixpkgs.nixlore.dev>
In-Reply-To: <105709.patch.a9d3237b5da1@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev> <105709.patch.a9d3237b5da1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#discussion_r534881583
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textx/default.nix b/pkgs/development/python-modules/textx/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  checkPhase = ''
> +     runHook preCheck
> +
> +     ${python.interpreter} -m py.test tests/functional
> +
> +     runHook postCheck

`pytestCheckHook` in `nativeBuildInputs` and than set `pytestFlagsArray = [ "tests/functional" ];`
