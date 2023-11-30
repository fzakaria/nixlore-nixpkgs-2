From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Optionally install training data with libpostal
Date: Thu, 30 Nov 2023 18:03:15 +0000
Message-ID: <240179.rc1411081037@nixpkgs.nixlore.dev>
In-Reply-To: <240179.patch.95d91ecfa786@nixpkgs.nixlore.dev>
References: <240179@nixpkgs.nixlore.dev> <240179.patch.95d91ecfa786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240179#discussion_r1411081037
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpostal/default.nix b/pkgs/development/libraries/libpostal/default.nix
> @@ -13,9 +44,9 @@ stdenv.mkDerivation rec {
> [...]
>    nativeBuildInputs = [ autoreconfHook ];
>  
> -  configureFlags = [
> -    "--disable-data-download"
> -  ] ++ lib.optionals stdenv.hostPlatform.isAarch64 [ "--disable-sse2" ];
> +  configureFlags = [ "--disable-data-download" ]
> +    ++ lib.optionals stdenv.hostPlatform.isAarch64 [ "--disable-sse2" ]
> +    ++ lib.optionals withData [ "--datadir=${data}/data" ];

I personally liked more the previous formatting. Could you maybe settle down on this:

```suggestion
  configureFlags = [
    "--disable-data-download"
  ] ++ lib.optionals stdenv.hostPlatform.isAarch64 [
    "--disable-sse2"
  ] ++ lib.optionals withData [
    "--datadir=${data}/data"
  ];
```

This is the formatting that best handles diffs in my experience.
