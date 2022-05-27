From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] MoniqueMonosynth: init at 2022-05-02
Date: Fri, 27 May 2022 17:02:35 +0000
Message-ID: <174801.rc883791574@nixpkgs.nixlore.dev>
In-Reply-To: <174801.patch.67498d470f62@nixpkgs.nixlore.dev>
References: <174801@nixpkgs.nixlore.dev> <174801.patch.67498d470f62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174801#discussion_r883791574
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/MoniqueMonosynth/default.nix b/pkgs/applications/audio/MoniqueMonosynth/default.nix
> @@ -0,0 +1,96 @@
> [...]
> +  # JUCE dlopen's these at runtime, crashes without them
> +  NIX_LDFLAGS = (toString [
> +    "-lX11"
> +    "-lXext"
> +    "-lXcursor"
> +    "-lXinerama"
> +    "-lXrandr"
> +  ]);

```suggestion
  NIX_LDFLAGS = [
    "-lX11"
    "-lXext"
    "-lXcursor"
    "-lXinerama"
    "-lXrandr"
  ];
```
