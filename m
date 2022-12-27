From: "MidAutumnMoon" <MidAutumnMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5Packages.okular: add option to build without qtspeech
Date: Tue, 27 Dec 2022 05:26:33 +0000
Message-ID: <207723.rc1057448271@nixpkgs.nixlore.dev>
In-Reply-To: <207723.patch.e772ade40ac7@nixpkgs.nixlore.dev>
References: <207723@nixpkgs.nixlore.dev> <207723.patch.e772ade40ac7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207723#discussion_r1057448271
X-GitHub-Login: MidAutumnMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/okular.nix b/pkgs/applications/kde/okular.nix
> @@ -27,6 +29,8 @@ mkDerivation {
>        --replace InitialPreference=3 InitialPreference=1
>    '';
>  
> +  cmakeFlags = lib.optional withSpeech "-DFORCE_NOT_REQUIRED_DEPENDENCIES=Qt5TextToSpeech";

```suggestion
  cmakeFlags = lib.optional (!withSpeech) "-DFORCE_NOT_REQUIRED_DEPENDENCIES=Qt5TextToSpeech";
```
