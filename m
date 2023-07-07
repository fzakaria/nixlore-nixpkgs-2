From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] datadog-agent: 7.38.1 -> 7.45.1
Date: Fri, 07 Jul 2023 19:05:40 +0000
Message-ID: <242116.rc1256331834@nixpkgs.nixlore.dev>
In-Reply-To: <242116.patch.aae530ab37c3@nixpkgs.nixlore.dev>
References: <242116@nixpkgs.nixlore.dev> <242116.patch.aae530ab37c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242116#discussion_r1256331834
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dd-agent/datadog-agent.nix b/pkgs/tools/networking/dd-agent/datadog-agent.nix
> @@ -35,7 +35,7 @@ let
>      cmakeFlags = ["-DBUILD_DEMO=OFF" "-DDISABLE_PYTHON2=ON"];
>    };
>  
> -in buildGoModule rec {
> +in buildGo118Module rec {

Please note that a previous PR that unpinned the version of go here broke the package due to a transitive dep.
