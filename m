From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lv_img_conv: init at 0.4.0
Date: Sun, 15 Jan 2023 14:47:45 +0000
Message-ID: <204924.rc1070611056@nixpkgs.nixlore.dev>
In-Reply-To: <204924.rc1070492222@nixpkgs.nixlore.dev>
References: <204924@nixpkgs.nixlore.dev> <204924.rc1070492222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204924#discussion_r1070611056
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9312,6 +9312,10 @@ with pkgs;
>  
>    lv = callPackage ../tools/text/lv { };
>  
> +  lv_img_conv = callPackage ../development/tools/lv_img_conv  {
> +    inherit (darwin.apple_sdk.frameworks) CoreText;

Until there is a solution to that issue, inheriting Darwin frameworks is the current practice. (Cross-compilation isn't relevant on Darwin.)
