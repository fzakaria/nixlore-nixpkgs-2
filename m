From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] segger-jlink: init at 7.20
Date: Thu, 08 Jul 2021 00:44:08 +0000
Message-ID: <121601.rc665793043@nixpkgs.nixlore.dev>
In-Reply-To: <121601.patch.565445ecb7c0@nixpkgs.nixlore.dev>
References: <121601@nixpkgs.nixlore.dev> <121601.patch.565445ecb7c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121601#discussion_r665793043
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/segger-jlink/default.nix b/pkgs/development/tools/misc/segger-jlink/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +    [2]: https://www.segger.com/purchase/licensing/
> +  '';
> +
> +in stdenv.mkDerivation {
> +  pname = "segger-jlink";
> +  inherit version;
> +
> +  src = assert !acceptLicense -> throwLicense; fetchurl {

```suggestion
  src = fetchurl {
```
