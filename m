From: "epetousis" <epetousis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yabai: 3.3.10 -> 4.0.2
Date: Mon, 29 Aug 2022 09:40:53 +0000
Message-ID: <188781.rc957100603@nixpkgs.nixlore.dev>
In-Reply-To: <188781.rc957072680@nixpkgs.nixlore.dev>
References: <188781@nixpkgs.nixlore.dev> <188781.rc957072680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188781#discussion_r957100603
X-GitHub-Login: epetousis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/yabai/default.nix b/pkgs/os-specific/darwin/yabai/default.nix
> @@ -1,25 +1,19 @@
> [...]
> -    sha256 = "sha256-8O6//T894C32Pba3F2Z84Z6VWeCXlwml3xsXoIZGqL0=";
> +  src = fetchTarball {
> +    url = "https://github.com/koekeishiya/${pname}/releases/download/v${version}/${pname}-v${version}.tar.gz";
> +    sha256 = "00nxzk1g0hd8jqd1r0aig6wdsbpk60551qxnvvqb9475i8qbzjf6";
>    };
>  
> -  nativeBuildInputs = [ xxd ];
> -

From what I can see, yabai doesn't appear to have any problematic references to non-writeable nix directories or nix stores, and doesn't appear to have any dependencies that need to be referenced in the derivation.
