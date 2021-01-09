From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Sat, 09 Jan 2021 22:47:34 +0000
Message-ID: <105709.rc554482255@nixpkgs.nixlore.dev>
In-Reply-To: <105709.patch.895b6b58b0e0@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev> <105709.patch.895b6b58b0e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#discussion_r554482255
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/symbiflow-fasm/default.nix b/pkgs/development/python-modules/symbiflow-fasm/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "SymbiFlow";
> +    repo = "fasm";
> +    rev = "4857dde757edd88688c2faf808774d85bdbe3900";
> +    sha256 = "1za7f8slf8wvp1mfbfc3vdv61115p49k0vwngs4db6ips1qg1435";
> +  };
> +
> +  buildInputs = [ textx ];

this is a python package, it should go in `nativeBuildInputs` if it's being executed, `propagatedBuildInputs` if it's being used at runtime.

`buildInputs` would only be necessary if the package is trying to link against it (unlikely, but might be possible).
