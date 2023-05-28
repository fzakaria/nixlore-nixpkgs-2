From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clblast: init at 1.5.3
Date: Sun, 28 May 2023 18:06:54 +0000
Message-ID: <232897.rc1208615602@nixpkgs.nixlore.dev>
In-Reply-To: <232897.patch.fec45da9ca3a@nixpkgs.nixlore.dev>
References: <232897@nixpkgs.nixlore.dev> <232897.patch.fec45da9ca3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232897#discussion_r1208615602
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/clblast/default.nix b/pkgs/development/libraries/science/math/clblast/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    substituteInPlace clblast.pc.in \
> +      --replace "\''${prefix}/" "" \
> +      --replace "\''${exec_prefix}/" "" \
> +  '';
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  buildInputs = lib.optionals (!stdenv.isDarwin) [

```suggestion
  buildInputs = lib.optionals stdenv.isLinux [
```
