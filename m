From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add Symbiflow + prjxray for OSS Xilinx FPGA development
Date: Wed, 02 Dec 2020 20:29:14 +0000
Message-ID: <105709.rc534460789@nixpkgs.nixlore.dev>
In-Reply-To: <105709.r543210608@nixpkgs.nixlore.dev>
References: <105709@nixpkgs.nixlore.dev> <105709.r543210608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105709#discussion_r534460789
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/symbiflow-yosys-plugins/make.patch b/pkgs/development/compilers/symbiflow-yosys-plugins/make.patch
> @@ -0,0 +1,52 @@
> [...]
> +--- a/fasm-plugin/Makefile
> ++++ b/fasm-plugin/Makefile
> +@@ -2,7 +2,7 @@ CXX = $(shell yosys-config --cxx)
> + CXXFLAGS = $(shell yosys-config --cxxflags)
> + LDFLAGS = $(shell yosys-config --ldflags)
> + LDLIBS = $(shell yosys-config --ldlibs)
> +-PLUGINS_DIR = $(shell yosys-config --datdir)/plugins
> ++PLUGINS_DIR ?= /usr/share/yosys/plugins

Makes sense to submit the `s/ = / ?= /` change to the upstream.
