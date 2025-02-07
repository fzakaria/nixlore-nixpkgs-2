From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] open-jtalk: init at 1.11
Date: Fri, 07 Feb 2025 20:03:56 +0000
Message-ID: <203607.rc1947121094@nixpkgs.nixlore.dev>
In-Reply-To: <203607.patch.a9f96e7e4e20@nixpkgs.nixlore.dev>
References: <203607@nixpkgs.nixlore.dev> <203607.patch.a9f96e7e4e20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203607#discussion_r1947121094
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/hts-voice-nitech-jp-atr503-m001/package.nix b/pkgs/by-name/ht/hts-voice-nitech-jp-atr503-m001/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +    url = "mirror://sourceforge/open-jtalk/HTS%20voice/hts_voice_nitech_jp_atr503_m001-${version}/hts_voice_nitech_jp_atr503_m001-${version}.tar.gz";
> +    sha256 = "sha256-LlVciEgiZ7KTHH28fswOPfFA1vaPyROqSCLzNsngrfw=";
> +  };
> +
> +  installPhase = ''
> +    mkdir -p $out/share/hts-voice
> +    cp nitech_jp_atr503_m001.htsvoice $out/share/hts-voice/
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall

    install -Dm644 nitech_jp_atr503_m001.htsvoice -t $out/share/hts-voice/

    runHook postInstall
  '';
```
https://nixos.org/manual/nixpkgs/unstable/#sec-stdenv-phases
