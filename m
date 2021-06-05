From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add keyboard option to android emulator
Date: Sat, 05 Jun 2021 16:02:28 +0000
Message-ID: <121692.rc646006912@nixpkgs.nixlore.dev>
In-Reply-To: <121692@nixpkgs.nixlore.dev>
References: <121692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121692#discussion_r646006912
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/emulate-app.nix b/pkgs/development/mobile/androidenv/emulate-app.nix
> @@ -80,6 +82,14 @@ stdenv.mkDerivation {
> [...]
>          ''}
>  
> +        echo "hw.lcd.density=${toString dpi}" >> $ANDROID_SDK_HOME/.android/avd/device.avd/config.ini
> +
> +        ${lib.optionalString enableKeyboard ''
> +          # Enable keyboard
> +          echo "hw.keyboard=yes" >> $ANDROID_SDK_HOME/.android/avd/device.avd/config.ini
> +          echo "hw.mainKeys=yes" >> $ANDROID_SDK_HOME/.android/avd/device.avd/config.ini

```suggestion
          {
             echo "hw.keyboard=yes"
             echo "hw.mainKeys=yes"
          } >> $ANDROID_SDK_HOME/.android/avd/device.avd/config.ini
```
Remove redundant comment, group echos to make it clearer that they're appended to the same file.
