From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatmp3: init at 3.8
Date: Mon, 06 Jul 2020 06:33:05 +0000
Message-ID: <92296.rc450009517@nixpkgs.nixlore.dev>
In-Reply-To: <92296.patch.6329518af371@nixpkgs.nixlore.dev>
References: <92296@nixpkgs.nixlore.dev> <92296.patch.6329518af371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92296#discussion_r450009517
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/whatmp3/default.nix b/pkgs/applications/audio/whatmp3/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +      --prefix PATH ":" ${flac}/bin \
> +      --prefix PATH ":" ${lame}/bin \
> +      --prefix PATH ":" ${vorbis-tools}/bin \
> +      --prefix PATH ":" ${vorbisgain}/bin \
> +      --prefix PATH ":" ${mktorrent}/bin \
> +      --prefix PATH ":" ${mp3gain}/bin \
> +      --prefix PATH ":" ${aacgain}/bin \
> +      --prefix PATH ":" ${sox}/bin

You can use

```suggestion
      --prefix PATH ":" "${stdenv.lib.makeBinPath [
        flac
        lame
        vorbis-tools
        vorbisgain
        mktorrent
        mp3gain
        aacgain
        sox
      ]}"
```
