From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cve-bin-tool: 3.0 -> 3.1.1
Date: Tue, 21 Jun 2022 09:27:14 +0000
Message-ID: <178406.rc902382778@nixpkgs.nixlore.dev>
In-Reply-To: <178406.patch.d76ec3bf39a4@nixpkgs.nixlore.dev>
References: <178406@nixpkgs.nixlore.dev> <178406.patch.d76ec3bf39a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178406#discussion_r902382778
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cve-bin-tool/default.nix b/pkgs/tools/security/cve-bin-tool/default.nix
> @@ -65,7 +67,11 @@ buildPythonApplication rec {
>      cchardet
>      # needed by brotlipy
>      pillow
> -  ];
> +  ] ++ (with pythonPackages; [

pythonPackages shouldn't actually be necessary, just adding setuptools to the inputs will work
