From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: init at 0.1.1
Date: Thu, 07 Jul 2022 16:06:43 +0000
Message-ID: <180299.rc916048987@nixpkgs.nixlore.dev>
In-Reply-To: <180299.r1031832025@nixpkgs.nixlore.dev>
References: <180299@nixpkgs.nixlore.dev> <180299.r1031832025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180299#discussion_r916048987
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/darwin.nix b/pkgs/development/web/bun/darwin.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +    x86_64-darwin = {
> +      arch = "x64";
> +      sha256 = "06q8cajxra8lgyd1ap6iqzqdw31gkvlc6l2ma0mm22y63msgdn8b";
> +    };
> +  }.${stdenvNoCC.hostPlatform.system} or (throw "Unsupported system: ${stdenvNoCC.hostPlatform.system}");
> +in
> +stdenv.mkDerivation {

```suggestion
stdenvNoCC.mkDerivation {
```

mixed use of `stdenv` and `stdenvNoCC`
