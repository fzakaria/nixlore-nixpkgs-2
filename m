From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cve-bin-tool: 3.0 -> 3.1.1
Date: Tue, 21 Jun 2022 10:28:06 +0000
Message-ID: <178406.rc902442595@nixpkgs.nixlore.dev>
In-Reply-To: <178406.rc902389438@nixpkgs.nixlore.dev>
References: <178406@nixpkgs.nixlore.dev> <178406.rc902389438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178406#discussion_r902442595
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cve-bin-tool/default.nix b/pkgs/tools/security/cve-bin-tool/default.nix
> @@ -47,6 +48,7 @@ buildPythonApplication rec {
>      pytest-xdist
>      pytest-cov
>      pytest-asyncio
> +    pytest-mock

Yeah I guess since we're not running any tests just deleting all lines matching `pytest` will do for now.

maybe `sed '/^pytest/d' -i requirements.txt`

There is also a test file that checks requirements.txt is inline with requirements.csv but I dont think we run that either
