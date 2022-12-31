From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roc-toolkit: add sox support
Date: Sat, 31 Dec 2022 08:02:18 +0000
Message-ID: <156892.rc1059606811@nixpkgs.nixlore.dev>
In-Reply-To: <156892.patch.c0fd51a23c7d@nixpkgs.nixlore.dev>
References: <156892@nixpkgs.nixlore.dev> <156892.patch.c0fd51a23c7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156892#discussion_r1059606811
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/roc-toolkit/default.nix b/pkgs/development/libraries/audio/roc-toolkit/default.nix
> @@ -37,15 +39,16 @@ stdenv.mkDerivation rec {
>      libunwind
>      openfec
>      libpulseaudio
> +    sox
>    ];

While we're at this:

```suggestion
  ]
  ++ lib.optional libunwindSupport libunwind
  ++ lib.optional openfecSupport openfec
  ++ lib.optional pulseaudioSupport libpulseaudio
  ++ lib.optional soxSupport sox;
```

Or we can just drop the flags, as they are not used in nixpkgs.
