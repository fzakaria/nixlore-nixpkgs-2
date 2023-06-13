From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: split getent into its own output
Date: Tue, 13 Jun 2023 08:42:23 +0000
Message-ID: <236458.rc1227759379@nixpkgs.nixlore.dev>
In-Reply-To: <236458.rc1222071971@nixpkgs.nixlore.dev>
References: <236458@nixpkgs.nixlore.dev> <236458.rc1222071971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236458#discussion_r1227759379
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -165,10 +165,18 @@ stdenv.mkDerivation ({
>      "OBJCOPY=${stdenv.cc.targetPrefix}objcopy"
>    ];
>  
> +  postInstall = (args.postInstall or "") + ''
> +    moveToOutput bin/getent $getent

As stated in the release-notes by Linus, using `getent` rather than `getBin glibc` is actually the right way to reference `getent`, so that's a good thing -> resolving this comment.
