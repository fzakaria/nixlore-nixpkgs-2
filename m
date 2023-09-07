From: "TheBrainScrambler" <TheBrainScrambler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zcfan: init at 1.2.1
Date: Thu, 07 Sep 2023 09:34:54 +0000
Message-ID: <253579.rc1318349153@nixpkgs.nixlore.dev>
In-Reply-To: <253579.rc1317270397@nixpkgs.nixlore.dev>
References: <253579@nixpkgs.nixlore.dev> <253579.rc1317270397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253579#discussion_r1318349153
X-GitHub-Login: TheBrainScrambler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/zcfan/default.nix b/pkgs/tools/system/zcfan/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +      --replace "/usr/local" $out
> +  '';
> +
> +  buildPhase = ''
> +    make DESTDIR=$out install
> +  '';
> +
> +  installCheckPhase = ''

Uh I think you must be confusing with https://github.com/NixOS/nixpkgs/pull/253561 because there's no cmake here.

I am wondering here if there are hooks like `preInstallCheck` and `postInstallCheck` that should be run with `runHook`. I don't know if there are
