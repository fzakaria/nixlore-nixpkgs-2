From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Thu, 06 Jul 2023 15:02:32 +0000
Message-ID: <241741.rc1254571236@nixpkgs.nixlore.dev>
In-Reply-To: <241741.rc1254433532@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.rc1254433532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1254571236
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/zig-packages/build-zig-package/default.nix b/pkgs/development/zig-packages/build-zig-package/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    runHook preCheck
> +    zig build test
> +    runHook postCheck
> +  '';
> +
> +  installPhase = attrs.installPhase or ''
> +    runHook preInstall
> +    zig build -Drelease-safe -Dcpu=baseline --prefix $out install

It doesn't rebuild twice, this was the only way to copy the result to the nix store without throwing an access denied error. I do agree however, I would love to hear his opinion.
