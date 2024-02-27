From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portaudio: only include alsa in linux builds
Date: Tue, 27 Feb 2024 08:41:38 +0000
Message-ID: <214474.rc1503842613@nixpkgs.nixlore.dev>
In-Reply-To: <214474.patch.a9b5cd3c1690@nixpkgs.nixlore.dev>
References: <214474@nixpkgs.nixlore.dev> <214474.patch.a9b5cd3c1690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214474#discussion_r1503842613
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/portaudio/default.nix b/pkgs/development/libraries/portaudio/default.nix
> @@ -8,7 +8,8 @@
>  , AudioToolbox
>  , CoreAudio
>  , CoreServices
> -, Carbon }:
> +, Carbon
> +, withALSA ? stdenv.hostPlatform.isLinux && !stdenv.isDarwin }:

```suggestion
, withALSA ? stdenv.hostPlatform.isLinux && !stdenv.isDarwin
}:
```
Small formatting nitpick :)
