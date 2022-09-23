From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bash: fix android cross-compile
Date: Fri, 23 Sep 2022 18:57:05 +0000
Message-ID: <192630.rc978981836@nixpkgs.nixlore.dev>
In-Reply-To: <192630.patch.db31db7e84a0@nixpkgs.nixlore.dev>
References: <192630@nixpkgs.nixlore.dev> <192630.patch.db31db7e84a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192630#discussion_r978981836
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/bash/5.1.nix b/pkgs/shells/bash/5.1.nix
> @@ -33,7 +33,9 @@ stdenv.mkDerivation rec {
>      sha256 = "1alv68wplnfdm6mh39hm57060xgssb9vqca4yr1cyva0c342n0fc";
>    };
>  
> -  hardeningDisable = [ "format" ];
> +  hardeningDisable = [ "format" ]
> +  # https://android.googlesource.com/platform/bionic/+/1342527b5791a53bf441322ab9adf41c8e060a1e%5E2..1342527b5791a53bf441322ab9adf41c8e060a1e/
> +  ++ optional (stdenv.hostPlatform.useAndroidPrebuilt or false) "fortify";

I would do it this way; this is a property of bionic itself not just prebuilding, right?
```suggestion
  ++ optional (stdenv.hostPlatform.libc == "bionic") "fortify";
```
