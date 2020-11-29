From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] criu: Switch to Python 3
Date: Sun, 29 Nov 2020 16:24:46 +0000
Message-ID: <105360.rc532232343@nixpkgs.nixlore.dev>
In-Reply-To: <105360.patch.042141582453@nixpkgs.nixlore.dev>
References: <105360@nixpkgs.nixlore.dev> <105360.patch.042141582453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105360#discussion_r532232343
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/criu/default.nix b/pkgs/os-specific/linux/criu/default.nix
> @@ -12,8 +12,9 @@ stdenv.mkDerivation rec {
>    };
>  
>    enableParallelBuilding = true;
> -  nativeBuildInputs = [ pkgconfig docbook_xsl which makeWrapper docbook_xml_dtd_45 ];
> -  buildInputs = [ protobuf protobufc asciidoc xmlto libpaper libnl libcap libnet python iptables ];
> +  nativeBuildInputs = [ pkgconfig docbook_xsl which makeWrapper docbook_xml_dtd_45 python3 python3.pkgs.wrapPython ];
> +  buildInputs = [ protobuf protobufc asciidoc xmlto libpaper libnl libcap libnet iptables ];
> +  propagatedBuildInputs = with python3.pkgs; [ python python3.pkgs.protobuf ];

Need to use `python3.pkgs.protobuf` instead of `protobuf` here. I realized this after opening the PR (s. description) but seems like I didn't test it properly back then (maybe I did already replace `wrapPythonPrograms` with `wrapPythonProgramsIn ...`).
