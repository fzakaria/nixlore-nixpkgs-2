From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openalSoft: 1.21.1 -> 1.22.0
Date: Thu, 28 Apr 2022 09:06:45 +0000
Message-ID: <170535.rc860659651@nixpkgs.nixlore.dev>
In-Reply-To: <170535.patch.8410b41acb4b@nixpkgs.nixlore.dev>
References: <170535@nixpkgs.nixlore.dev> <170535.patch.8410b41acb4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170535#discussion_r860659651
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openal-soft/default.nix b/pkgs/development/libraries/openal-soft/default.nix
> @@ -1,40 +1,42 @@
> [...]
> +    ++ lib.optional pipewireSupport pipewire
>      ++ lib.optional pulseSupport libpulseaudio
>      ++ lib.optionals stdenv.isDarwin [ CoreServices AudioUnit AudioToolbox ];
>  
> -  NIX_LDFLAGS = toString (
> -    lib.optional alsaSupport "-lasound"
> -    ++ lib.optional pulseSupport "-lpulse");
> +  cmakeFlags = [ "-DALSOFT_DLOPEN=OFF" ];

```suggestion
  cmakeFlags = [
    # Would be nice to add a comment what this is for.
    "-DALSOFT_DLOPEN=OFF"
  ];
```

and also include an overview of the changes in the commit message.
