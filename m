From: "DzmitrySudnik" <DzmitrySudnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yajl: fix url for fetching archive
Date: Thu, 21 Apr 2022 15:05:39 +0000
Message-ID: <169589.rc855291358@nixpkgs.nixlore.dev>
In-Reply-To: <169589.patch.1575eb8c3bc9@nixpkgs.nixlore.dev>
References: <169589@nixpkgs.nixlore.dev> <169589.patch.1575eb8c3bc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169589#discussion_r855291358
X-GitHub-Login: DzmitrySudnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/yajl/default.nix b/pkgs/development/libraries/yajl/default.nix
> @@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
>    src = fetchFromGitHub {
>      owner = "lloyd";
>      repo = "yajl";
> -    rev = version;
> +    rev = "refs/heads/"+version;

I believe that should be "refs/tags/". "refs/heads/" gives a different sha256.
