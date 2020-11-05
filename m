From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of cross-compilation to Knuth's MMIX
Date: Thu, 05 Nov 2020 12:08:27 +0000
Message-ID: <102766.rc518002969@nixpkgs.nixlore.dev>
In-Reply-To: <102766.rc518001144@nixpkgs.nixlore.dev>
References: <102766@nixpkgs.nixlore.dev> <102766.rc518001144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102766#discussion_r518002969
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mmixware/default.nix b/pkgs/development/tools/mmixware/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    "substituteInPlace Makefile --replace 'rm abstime.h' ''"
> +  (lib.optionalString stdenv.targetPlatform.isMmix ''
> +    mmotype abstime
> +    substituteInPlace Makefile --replace './abstime' 'mmix abstime'
> +  '')]
> +  ;
> +
> +  nativeBuildInputs = [ tetex ] ++ lib.optional stdenv.targetPlatform.isMmix mmixware;

Oops I accidentally committed this.
