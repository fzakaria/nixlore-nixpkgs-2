From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] online-judge-tools: init at 11.5.1
Date: Tue, 16 Nov 2021 16:36:48 +0000
Message-ID: <146267.rc750459647@nixpkgs.nixlore.dev>
In-Reply-To: <146267@nixpkgs.nixlore.dev>
References: <146267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146267#discussion_r750459647
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/online-judge-tools/default.nix b/pkgs/tools/misc/online-judge-tools/default.nix
> @@ -0,0 +1,42 @@
> +{ git, lib, python3Packages, ... }:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "online-judge-tools";
> +  version = "11.5.1";
> +  format = "wheel";
> +

if this is going to be packaged as a module. then all you need to do is `  online-judge-tools = with python3Packages; toPythonApplication online-judge-tools;` in `all-packages.nix`
