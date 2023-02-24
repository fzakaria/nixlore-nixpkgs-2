From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] betterbird: init at 102.8.0-bb30
Date: Fri, 24 Feb 2023 11:14:30 +0000
Message-ID: <217930.rc1116845059@nixpkgs.nixlore.dev>
In-Reply-To: <217930.patch.6b6f3f188c1e@nixpkgs.nixlore.dev>
References: <217930@nixpkgs.nixlore.dev> <217930.patch.6b6f3f188c1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217930#discussion_r1116845059
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -546,19 +546,9 @@ buildStdenv.mkDerivation ({
> [...]
> -    inherit ffmpegSupport;
> -    inherit gssSupport;
> -    inherit tests;
> -    inherit gtk3;
> -    inherit wasiSysRoot;
> +    inherit version application binaryName extraPatches tests updateScript;
> +    inherit alsaSupport ffmpegSupport gssSupport jackSupport pipewireSupport sndioSupport;
> +    inherit gtk3 nspr wasiSysRoot;

This is going to be discussed by the RFC 101 team some more, but probably the suggested syntax will end up something like this:

```
    inherit
      updateScript
      version
      alsaSupport
      binaryName
      jackSupport
      pipewireSupport
      sndioSupport
      nspr
      ffmpegSupport
      gssSupport
      tests
      gtk3
      wasiSysRoot
    ;
```

(With grouping done through blank lines and comments.)

In the mean time, I strongly suggest sticking to the status quo as much as possible to avoid unnecessary review churn.
