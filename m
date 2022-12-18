From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsautocomplete: init at 0.58.2
Date: Sun, 18 Dec 2022 09:44:39 +0000
Message-ID: <206407.rc1051564479@nixpkgs.nixlore.dev>
In-Reply-To: <206407.patch.618b935c67a9@nixpkgs.nixlore.dev>
References: <206407@nixpkgs.nixlore.dev> <206407.patch.618b935c67a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206407#discussion_r1051564479
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/hooks/default.nix
> @@ -54,11 +55,12 @@ in
>      } ./dotnet-install-hook.sh) { };
>  
>    dotnetFixupHook = callPackage ({ }:
> +    let dep = if isDotnetTool then dotnet-sdk else dotnet-runtime; in

Why is this needed?
