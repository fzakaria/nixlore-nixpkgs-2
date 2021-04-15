From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swagger-codegen3: init at 3.0.25
Date: Thu, 15 Apr 2021 16:52:02 +0000
Message-ID: <111930.rc614237752@nixpkgs.nixlore.dev>
In-Reply-To: <111930.rc570322340@nixpkgs.nixlore.dev>
References: <111930@nixpkgs.nixlore.dev> <111930.rc570322340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111930#discussion_r614237752
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/swagger-codegen/default.nix b/pkgs/tools/networking/swagger-codegen/default.nix
> @@ -11,8 +11,8 @@ stdenv.mkDerivation rec {
> [...]
>    src = fetchurl {
> -    url = "https://repo1.maven.org/maven2/io/swagger/${pname}-cli/${version}/${jarfilename}";
> -    sha256 = "06xx42ayh4xqpr71lq1hj7kv1v6m9ld9jm1d15fhs935zqckv32a";
> +    url = "https://repo1.maven.org/maven2/io/swagger/codegen/v3/${pname}-cli/${version}/${jarfilename}";
> +    sha256 = "0akkc0mdxp2mhn8dl3lwv6y11b718aza78cndn9p7736ffw5q6s0";
>    };
>  
>    phases = [ "installPhase" ];

I've also changed the whole structure and move the package into new directory (swagger-codegen3) since I realized we might need both the current `swagger-codegen` (for v2) and this one. I've also changed the output binary name (appended `3` at the end) so that it would be possible to have both installed concurrently.
