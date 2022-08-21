From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dexed: init at unstable-2022-07-09
Date: Sun, 21 Aug 2022 03:24:28 +0000
Message-ID: <186137.rc950780541@nixpkgs.nixlore.dev>
In-Reply-To: <186137.patch.63ad6465b142@nixpkgs.nixlore.dev>
References: <186137@nixpkgs.nixlore.dev> <186137.patch.63ad6465b142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186137#discussion_r950780541
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/dexed/default.nix b/pkgs/applications/audio/dexed/default.nix
> @@ -0,0 +1,107 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [

```suggestion
  buildInputs = lib.optionals stdenv.isLinux [
```
this can also be shortened for isDarwin.
