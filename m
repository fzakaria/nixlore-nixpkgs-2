From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: Add back qtWrapperArgs
Date: Tue, 16 Mar 2021 15:52:34 +0000
Message-ID: <116408.rc595304459@nixpkgs.nixlore.dev>
In-Reply-To: <116408.rc595184569@nixpkgs.nixlore.dev>
References: <116408@nixpkgs.nixlore.dev> <116408.rc595184569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116408#discussion_r595304459
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
> @@ -55,6 +55,10 @@ mkDerivation rec {
>      sqlite
>    ];
>  
> +  qtWrapperArgs = [
> +    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libsecret ]}"

This basically just removes the indirection through `makeLibraryPath`, as it is only called with one argument, and thus the indirection (mapping + string concat) is not needed. But it would only make sense if it is not expected that additional paths might be added in the near future.
