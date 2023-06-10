From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] wyoming-piper: init at 0.0.3, wyoming-faster-whisper: init at 0.0.3
Date: Sat, 10 Jun 2023 04:33:42 +0000
Message-ID: <236875.rc1225085859@nixpkgs.nixlore.dev>
In-Reply-To: <236875.patch.f213f33f1565@nixpkgs.nixlore.dev>
References: <236875@nixpkgs.nixlore.dev> <236875.patch.f213f33f1565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236875#discussion_r1225085859
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/wyoming/faster-whisper.nix b/nixos/modules/services/audio/wyoming/faster-whisper.nix
> @@ -0,0 +1,162 @@
> [...]
> +          StateDirectory = "wyoming/faster-whisper";
> +          # https://github.com/home-assistant/addons/blob/master/whisper/rootfs/etc/s6-overlay/s6-rc.d/whisper/run
> +          ExecStart = ''
> +            ${cfg.package}/bin/wyoming-faster-whisper \
> +              --data-dir $STATE_DIRECTORY \
> +              --download-dir $STATE_DIRECTORY \
> +              --model ${options.model} \
> +              --language ${options.language} \

The `options.language` option is not defined. Should be something like:
```nix
language = mkOption {
  type = types.enum [
    "auto"
    "af"
    "am"
    "ar"
    "as"
    "az"
    "ba"
    "be"
    "bg"
    "bn"
    "bo"
    "br"
    "bs"
    "ca"
    "cs"
    "cy"
    "da"
    "de"
    "el"
    "en"
    "es"
    "et"
    "eu"
    "fa"
    "fi"
    "fo"
    "fr"
    "gl"
    "gu"
    "ha"
    "haw"
    "he"
    "hi"
    "hr"
    "ht"
    "hu"
    "hy"
    "id"
    "is"
    "it"
    "ja"
    "jw"
    "ka"
    "kk"
    "km"
    "kn"
    "ko"
    "la"
    "lb"
    "ln"
    "lo"
    "lt"
    "lv"
    "mg"
    "mi"
    "mk"
    "ml"
    "mn"
    "mr"
    "ms"
    "mt"
    "my"
    "ne"
    "nl"
    "nn"
    "no"
    "oc"
    "pa"
    "pl"
    "ps"
    "pt"
    "ro"
    "ru"
    "sa"
    "sd"
    "si"
    "sk"
    "sl"
    "sn"
    "so"
    "sq"
    "sr"
    "su"
    "sv"
    "sw"
    "ta"
    "te"
    "tg"
    "th"
    "tk"
    "tl"
    "tr"
    "tt"
    "uk"
    "ur"
    "uz"
    "vi"
    "yi"
    "yo"
    "zh"
  ];
  default = "auto";
  example = "en";
};
```

From https://github.com/home-assistant/addons/blob/master/whisper/config.yaml#L20
