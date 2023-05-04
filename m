From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doxygen: enable sqlite3 output
Date: Thu, 04 May 2023 16:57:21 +0000
Message-ID: <227485.rc1185277504@nixpkgs.nixlore.dev>
In-Reply-To: <227485.rc1185262435@nixpkgs.nixlore.dev>
References: <227485@nixpkgs.nixlore.dev> <227485.rc1185262435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227485#discussion_r1185277504
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/documentation/doxygen/default.nix b/pkgs/development/tools/documentation/doxygen/default.nix
> @@ -19,16 +30,24 @@ stdenv.mkDerivation rec {
> [...]
>  
>    env.NIX_CFLAGS_COMPILE =
>      lib.optionalString stdenv.isDarwin "-mmacosx-version-min=10.9";
>  
> +  # put examples in an output so people/tools can test against them
> +  outputs = [ "out" "examples" ];
> +  postInstall = ''
> +    cp -r ../examples $examples

I'm not already familiar with it, but IIUC `moveToOutput` is for moving files from one output to another, but the examples aren't already in an output. Am I misreading it?
