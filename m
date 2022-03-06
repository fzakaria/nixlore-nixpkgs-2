From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Sun, 06 Mar 2022 15:56:18 +0000
Message-ID: <152733.rc820252908@nixpkgs.nixlore.dev>
In-Reply-To: <152733.rc782051045@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev> <152733.rc782051045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#discussion_r820252908
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundconverter/default.nix b/pkgs/applications/audio/soundconverter/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    export XDG_DATA_DIRS=$XDG_DATA_DIRS:${xdgPaths [gtk3 gsettings-desktop-schemas self]}
> +  '' + lib.optionalString (!faacSupport) ''
> +    substituteInPlace tests/testcases/integration.py --replace \
> +      "for encoder in ['fdkaacenc', 'faac', 'avenc_aac']:" \
> +      "for encoder in ['fdkaacenc', 'avenc_aac']:"
> +  '';
> +
> +  checkPhase = ''

On Ubuntu it works just fine:

![image](https://user-images.githubusercontent.com/2212681/156930904-0df5e374-0c29-440e-b474-07c82d5d60f6.png)

Maybe this is an issue with Nix version of Gio is built?
