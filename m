From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantalaimon: 0.6.3 -> 0.6.4; pythonPackages.matrix-nio: 0.12.0 -> 0.14.1
Date: Thu, 02 Jul 2020 18:43:43 +0000
Message-ID: <91968.rc449204994@nixpkgs.nixlore.dev>
In-Reply-To: <91968.rc448563744@nixpkgs.nixlore.dev>
References: <91968@nixpkgs.nixlore.dev> <91968.rc448563744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91968#discussion_r449204994
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix b/pkgs/applications/networking/instant-messengers/pantalaimon/default.nix
> @@ -51,6 +51,12 @@ buildPythonApplication rec {
>    # darwin has difficulty communicating with server, fails some integration tests
>    doCheck = !stdenv.isDarwin;
> 
> +  postPatch = ''
> +    set -x
> +    sed -i 's/"matrix-nio\[e2e\] <= 0.14"/"matrix-nio[e2e] >= 0.14, < 0.15"/' setup.py

I'm in favor of removing upper bounds.
