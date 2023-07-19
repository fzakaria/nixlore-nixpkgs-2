From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] retroarch: auto-detect joypads
Date: Wed, 19 Jul 2023 15:06:14 +0000
Message-ID: <244339.rc1268214681@nixpkgs.nixlore.dev>
In-Reply-To: <244339.rc1268065161@nixpkgs.nixlore.dev>
References: <244339@nixpkgs.nixlore.dev> <244339.rc1268065161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244339#discussion_r1268214681
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/retroarch/wrapper.nix b/pkgs/applications/emulators/retroarch/wrapper.nix
> @@ -3,16 +3,28 @@
> [...]
> +  settingsPath = runCommand "declarative-retroarch.cfg"
> +    {
> +      value = lib.concatStringsSep "\n" (lib.mapAttrsToList (n: v: "${n} = \"${v}\"") settings);
> +      passAsFile = [ "value" ];
> +    }
> +    ''
> +      cp "$valuePath" "$out"
> +    '';

@bjornfor If it is possible we should just remove the current patches. I am not completely convinced because I remember trying a few of the flags in RetroArch and they did not work (they're not updated when the path changed when e.g. a new release), but I am not sure if I tried `--appendconfig`.

I would say you should try to submit the changes anyway, because as long it works as expected they should be backwards compatible (since we patch the code directly and would stop doing it, the change in functionality would be none).
