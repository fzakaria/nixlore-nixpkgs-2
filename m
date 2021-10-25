From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/54] Darwin stdenv bump LLVM to 11
Date: Mon, 25 Oct 2021 18:44:46 +0000
Message-ID: <126411.rc735868167@nixpkgs.nixlore.dev>
In-Reply-To: <126411.rc734714991@nixpkgs.nixlore.dev>
References: <126411@nixpkgs.nixlore.dev> <126411.rc734714991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126411#discussion_r735868167
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/default.nix b/pkgs/misc/cups/default.nix
> @@ -41,6 +41,8 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "lib" "dev" "man" ];
>  
> +  patches = [ ./0001-TargetConditionals.patch ];

On closer inspection, turns out it's not so simple. First hurdle was adding the include path as an absolute path since the make invocations change directories a lot. Second hurdle is `CFLAGS` gets appended in a way that has `-I..` precede the absolute path I added, which means the wrong `config.h` gets picked up anyway. Third hurdle is it seems the `xcode/config.h` isn't suitable for use everywhere in the project, creating new framework dependencies and requiring non-existent symbols from those (maybe 2.2.6 was already not compatible with macOS 10.12 frameworks? : s ).

All of this makes me think sticking to the patch is the more pragmatic/simple solution in this case. I did however re-introduce the a branch on the version of the package because two version exist simultaneously and the patch breaks building the newer version : /
