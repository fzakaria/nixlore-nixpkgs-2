From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xrdp: add support for audio
Date: Wed, 30 Aug 2023 03:47:00 +0000
Message-ID: <247256.rc1309599398@nixpkgs.nixlore.dev>
In-Reply-To: <247256.rc1287977672@nixpkgs.nixlore.dev>
References: <247256@nixpkgs.nixlore.dev> <247256.rc1287977672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247256#discussion_r1309599398
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/xrdp.nix b/nixos/tests/xrdp.nix
> @@ -18,6 +19,7 @@ import ./make-test-python.nix ({ pkgs, ...} : {
>        environment.systemPackages = [ pkgs.freerdp ];
>        services.xrdp.enable = true;
>        services.xrdp.defaultWindowManager = "${pkgs.icewm}/bin/icewm";
> +      hardware.pulseaudio.enable = true;

Almost

```
client # [   23.321148] wireplumber[1076]: RTKit error: org.freedesktop.DBus.Error.ServiceUnknown
client # [   23.323281] wireplumber[1076]: RTKit does not give us RTTimeUSecMax, using -1
client # [   23.344258] xrdp-sesman[1087]: Failure: No such entity
client # [   23.352406] xrdp-sesman[1067]: ? Can't load pulseaudio xrdp-sink
client # [   23.369724] xrdp-chansrv[1066]: [INFO ] sound_process_output_format:
client # [   23.373980] xrdp-chansrv[1066]: [INFO ]       wFormatNo       0
client # [   23.375868] xrdp-chansrv[1066]: [INFO ]       wFormatTag      WAVE_FORMAT_PCM
client # [   23.377956] xrdp-chansrv[1066]: [INFO ]       nChannels       2
client # [   23.383316] xrdp-chansrv[1066]: [INFO ]       nSamplesPerSec  44100
client # [   23.385645] xrdp-chansrv[1066]: [INFO ]       nAvgBytesPerSec 176400
client # [   23.389068] xrdp-chansrv[1066]: [INFO ]       nBlockAlign     4
client # [   23.391592] xrdp-chansrv[1066]: [INFO ]       wBitsPerSample  16
client # [   23.396210] xrdp-chansrv[1066]: [INFO ]       cbSize          0
client # [   23.399396] xrdp-chansrv[1066]: [INFO ] sound_process_output_format:
client # [   23.401068] xrdp-chansrv[1066]: [INFO ]       wFormatNo       1
client # [   23.405834] xrdp-chansrv[1066]: [INFO ]       wFormatTag      WAVE_FORMAT_PCM
client # [   23.410231] xrdp-chansrv[1066]: [INFO ]       nChannels       2
client # [   23.411796] xrdp-sesman[1088]: Failure: No such entity
client # [   23.412881] xrdp-chansrv[1066]: [INFO ]       nSamplesPerSec  22050
client # [   23.414157] xrdp-chansrv[1066]: [INFO ]       nAvgBytesPerSec 88200
client # [   23.415397] xrdp-chansrv[1066]: [INFO ]       nBlockAlign     4
client # [   23.416459] xrdp-chansrv[1066]: [INFO ]       wBitsPerSample  16
client # [   23.417953] xrdp-chansrv[1066]: [INFO ]       cbSize          0
client # [   23.419511] xrdp-chansrv[1066]: [INFO ] sound_process_training: round trip time 3
client # [   23.421796] xrdp-sesman[1067]: ? Can't load pulseaudio xrdp-source
client # [   23.487803] xrdp-sesman[1058]: rdpRRGetInfo:
```
