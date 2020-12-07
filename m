From: "penguwin" <penguwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] img-cat: init at 1.2.0
Date: Mon, 07 Dec 2020 20:18:25 +0000
Message-ID: <101937.rc537803523@nixpkgs.nixlore.dev>
In-Reply-To: <101937.rc530732252@nixpkgs.nixlore.dev>
References: <101937@nixpkgs.nixlore.dev> <101937.rc530732252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101937#discussion_r537803523
X-GitHub-Login: penguwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21862,6 +21862,8 @@ in
>  
>    imgcat = callPackage ../applications/graphics/imgcat { };
>  
> +  img-cat = callPackage ../applications/graphics/img-cat { };

I guess you're right, this can cause some confusion, especially as both programs are basically doing the same thing: outputting images on the terminal. However, this implementation achieves a higher display resolution by combining fore- & background colors on half-height blocks and graphic characters.

Maybe renaming the nix-package to `imgcat-go` better points out that this is the specific implementation written in go. 

cc @trashhalo
