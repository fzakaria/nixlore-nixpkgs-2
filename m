From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] qt6: add darwin support
Date: Fri, 25 Nov 2022 09:00:14 +0000
Message-ID: <202015.rc1032142686@nixpkgs.nixlore.dev>
In-Reply-To: <202015.r1194012694@nixpkgs.nixlore.dev>
References: <202015@nixpkgs.nixlore.dev> <202015.r1194012694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202015#discussion_r1032142686
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ladybird/default.nix b/pkgs/applications/networking/browsers/ladybird/default.nix
> @@ -43,12 +51,23 @@ in gcc11Stdenv.mkDerivation {
>    ];
>  
>    cmakeFlags = [
> -    "-DSERENITY_SOURCE_DIR=${serenity}"
> +    "-DSERENITY_SOURCE_DIR=${builtins.elemAt srcs 1}"

I don't like this. I'd prefer you give each source a name using a let statement, add them to `srcs` by their names and use the name here.
