From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino: use buildFHSUserEnv to support compilation of boards
Date: Fri, 19 Nov 2021 20:32:03 +0000
Message-ID: <144772.rc753514705@nixpkgs.nixlore.dev>
In-Reply-To: <144772.patch.5e4c4fe76ed6@nixpkgs.nixlore.dev>
References: <144772@nixpkgs.nixlore.dev> <144772.patch.5e4c4fe76ed6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144772#discussion_r753514705
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/arduino/arduino-core/chrootenv.nix b/pkgs/development/embedded/arduino/arduino-core/chrootenv.nix
> @@ -0,0 +1,34 @@
> [...]
> +        --replace '<ICON_NAME>' "$out/share/arduino/icons/128x128/apps/arduino.png"
> +      # icon file
> +      mkdir -p $out/share/arduino
> +      cp -r ${arduino-core-unwrapped.src}/build/shared/icons $out/share/arduino
> +    ''}
> +  '';
> +
> +  passthru.runScript = "arduino";

I think I should not have added passthru here
```suggestion
  runScript = "arduino";
```
