From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Initial buildZigPackage
Date: Wed, 05 Jul 2023 19:44:00 +0000
Message-ID: <241741.rc1253569027@nixpkgs.nixlore.dev>
In-Reply-To: <241741.rc1253510451@nixpkgs.nixlore.dev>
References: <241741@nixpkgs.nixlore.dev> <241741.rc1253510451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241741#discussion_r1253569027
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/zig-packages/build-zig-package/default.nix b/pkgs/development/zig-packages/build-zig-package/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    if (installPhase == null) then ''
> +      runHook preInstall
> +      zig build --prefix $out install
> +      runHook postInstall
> +    '' else
> +      installPhase;
> +
> +  meta = meta // {

@figsoda @fortuneteller2k  do I even need the meta attribute?
