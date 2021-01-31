From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxslt: use python3 on darwin
Date: Sun, 31 Jan 2021 18:19:36 +0000
Message-ID: <111212.rc567463796@nixpkgs.nixlore.dev>
In-Reply-To: <111212.rc567212508@nixpkgs.nixlore.dev>
References: <111212@nixpkgs.nixlore.dev> <111212.rc567212508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111212#discussion_r567463796
X-GitHub-Login: FRidh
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

> disabledIf (!isPy3k)

That's for in case the bindings are no longer Python 2 compatible.
