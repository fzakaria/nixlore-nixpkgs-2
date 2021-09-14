From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mimic: 1.2.0.2 -> 1.3.0.1
Date: Tue, 14 Sep 2021 12:48:22 +0000
Message-ID: <137816.rc708233062@nixpkgs.nixlore.dev>
In-Reply-To: <137816.patch.827b7b962ce3@nixpkgs.nixlore.dev>
References: <137816@nixpkgs.nixlore.dev> <137816.patch.827b7b962ce3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137816#discussion_r708233062
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mimic/default.nix b/pkgs/applications/audio/mimic/default.nix
> @@ -1,29 +1,37 @@
> [...]
>      libtool
>      icu
> +    pcre2
>    ] ++ lib.optional pulseaudioSupport libpulseaudio;
>  
> +  postInstall = ''
> +    wrapProgram $out/bin/mimic \
> +      --run "export ALSA_PLUGIN_DIR=${alsaPlugins}/lib/alsa-lib"

```suggestion
      --run "export ALSA_PLUGIN_DIR=${alsa-plugins}/lib/alsa-lib"
```
