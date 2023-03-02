From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Thu, 02 Mar 2023 17:46:31 +0000
Message-ID: <218265.rc1123503113@nixpkgs.nixlore.dev>
In-Reply-To: <218265.rc1123411935@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.rc1123411935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1123503113
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -11,7 +11,7 @@ args@
>  , fetchurl
>  , fontconfig
>  , freetype
> -, gcc
> +, gcc # :: String

Otherwise we get a "function called with unexpected arguments", since that attribute is present in `attrs`:) Maybe I should clarify the comment
