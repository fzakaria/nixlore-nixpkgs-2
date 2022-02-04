From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arrow-cpp: 6.0.1 -> 7.0.0
Date: Fri, 04 Feb 2022 20:46:34 +0000
Message-ID: <158157.rc799799945@nixpkgs.nixlore.dev>
In-Reply-To: <158157.rc799797424@nixpkgs.nixlore.dev>
References: <158157@nixpkgs.nixlore.dev> <158157.rc799797424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158157#discussion_r799799945
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/arrow-cpp/default.nix b/pkgs/development/libraries/arrow-cpp/default.nix
> @@ -156,6 +165,10 @@ stdenv.mkDerivation rec {
>      "-DARROW_COMPUTE=ON"
>      "-DARROW_CSV=ON"
>      "-DARROW_DATASET=ON"
> +    "-DARROW_ENGINE=${if enableEngine then "ON" else "OFF"}"
> +    "-DARROW_FILESYSTEM=${if enableFilesystem then "ON" else "OFF"}"
> +    "-DARROW_FLIGHT_SQL=${if enableFlightSql then "ON" else "OFF"}"
> +    "-DARROW_IPC=${if enableIpc then "ON" else "OFF"}"

Yeah. I was thinking that maybe not everyone using this package will want the kitchen sink since it's a rather large sink, but I suppose they have the option overriding `cmakeFlagsArray`.
