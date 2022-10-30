From: "anoadragon453" <anoadragon453@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ardour: 6.9 -> 7.1
Date: Sun, 30 Oct 2022 18:07:35 +0000
Message-ID: <196290.rc1008905164@nixpkgs.nixlore.dev>
In-Reply-To: <196290.patch.67929885e809@nixpkgs.nixlore.dev>
References: <196290@nixpkgs.nixlore.dev> <196290.patch.67929885e809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196290#discussion_r1008905164
X-GitHub-Login: anoadragon453
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/default.nix b/pkgs/applications/audio/ardour/default.nix
> @@ -56,20 +58,39 @@
> [...]
> +  };
> +
> +  bundledContent = fetchzip {
> +    url = "https://web.archive.org/web/20221026200824/http://stuff.ardour.org/loops/ArdourBundledMedia.zip";
> +    hash = "sha256-IbPQWFeyMuvCoghFl1ZwZNNcSvLNsH84rGArXnw+t7A=";
> +    # archive does not contain a single folder at the root
> +    stripRoot = false;
>    };

@magnetophon I'm having some trouble getting the bundled content installed. The hierarchy of the zip looks like:

```
$ ls ArdourBundledMedia
'MIDI Beats'  'MIDI Chords'  'MIDI Progressions'
```

The download completes successfully, but upon attempting to `install` the content later on, I get the following error:

```
install: creating directory '/nix/store/v2pbqk0yl7c51mnigvfjnxpspr16rky6-ardour-7.0/share/media'
install: omitting directory '/nix/store/vzmx96hjs7k1czfb0c8akpfzj8wbxac6-source'
error: builder for '/nix/store/bixsrrnilbcnx69lj6p8aks0w33pwjzd-ardour-7.0.drv' failed with exit code 1;
       last 10 log lines:
       > removed '/nix/store/v2pbqk0yl7c51mnigvfjnxpspr16rky6-ardour-7.0/share/icons/hicolor/256x256/apps/ardour7.png'
       > 'gtk2_ardour/resources/Ardour-icon_256px.png' -> '/nix/store/v2pbqk0yl7c51mnigvfjnxpspr16rky6-ardour-7.0/share/icons/hicolor/256x256/apps/ardour7.png'
       > removed '/nix/store/v2pbqk0yl7c51mnigvfjnxpspr16rky6-ardour-7.0/share/icons/hicolor/512x512/apps/ardour7.png'
       > 'gtk2_ardour/resources/Ardour-icon_512px.png' -> '/nix/store/v2pbqk0yl7c51mnigvfjnxpspr16rky6-ardour-7.0/share/icons/hicolor/512x512/apps/ardour7.png'
       > install: creating directory '/nix/store/v2pbqk0yl7c51mnigvfjnxpspr16rky6-ardour-7.0/share/man'
       > install: creating directory '/nix/store/v2pbqk0yl7c51mnigvfjnxpspr16rky6-ardour-7.0/share/man/man1'
       > 'ardour.1' -> '/nix/store/v2pbqk0yl7c51mnigvfjnxpspr16rky6-ardour-7.0/share/man/man1/ardour.1'
       > 'MIDI Beats'  'MIDI Chords'  'MIDI Progressions'
       > install: creating directory '/nix/store/v2pbqk0yl7c51mnigvfjnxpspr16rky6-ardour-7.0/share/media'
       > install: omitting directory '/nix/store/vzmx96hjs7k1czfb0c8akpfzj8wbxac6-source'
       For full logs, run 'nix log /nix/store/bixsrrnilbcnx69lj6p8aks0w33pwjzd-ardour-7.0.drv'.
```

Questions:

1. Should I be installing this to `$out/share/media`? That's my best guess based on [the original install script](https://github.com/Ardour/ardour/blob/14da117bc880ebcc8a805348a97acdae31b2753b/tools/linux_packaging/build#L758), but I'm not entirely sure.
2. Am I invoking `install` correctly? I assume not since I'm getting an error code.

Still a noob at nix packaging, so some advice would be appreciated :)
