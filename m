From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups: enable tests & add some key reverse-dependencies to `passthru.tests`
Date: Wed, 04 Dec 2024 08:02:06 +0000
Message-ID: <235748.rc1868910930@nixpkgs.nixlore.dev>
In-Reply-To: <235748.patch.6733e1380ffe@nixpkgs.nixlore.dev>
References: <235748@nixpkgs.nixlore.dev> <235748.patch.6733e1380ffe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235748#discussion_r1868910930
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/default.nix b/pkgs/misc/cups/default.nix
> @@ -141,8 +151,26 @@ stdenv.mkDerivation rec {
> [...]
> +    pycups = python3.pkgs.pycups;
> +    samba = samba.override { enablePrinting = true; };
>    };
>  
> +  doCheck = !stdenv.isDarwin;  # some locale tests fail on darwin
> +  nativeCheckInputs = [
> +    hostname
> +  ] ++ lib.optionals stdenv.isDarwin [

```suggestion
  doCheck = !stdenv.hostPlatform.isDarwin; # some locale tests fail on darwin
  nativeCheckInputs = [
    hostname
  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
```
