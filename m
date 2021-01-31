From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxslt: use python3 on darwin
Date: Sun, 31 Jan 2021 18:13:37 +0000
Message-ID: <111212.rc567463025@nixpkgs.nixlore.dev>
In-Reply-To: <111212.rc567212508@nixpkgs.nixlore.dev>
References: <111212@nixpkgs.nixlore.dev> <111212.rc567212508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111212#discussion_r567463025
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -3710,7 +3710,7 @@ in {
>  
>    libxslt = (toPythonModule (pkgs.libxslt.override {
>      pythonSupport = true;
> -    inherit python;
> +    python3 = python;

> A more elegant way would be to remove this line and add disabled to the package.

Like `disabledIf (!isPy3k)`?
