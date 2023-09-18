From: "sheeaza" <sheeaza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update overrides.nix, compile leaderf vim plugin
Date: Mon, 18 Sep 2023 15:59:34 +0000
Message-ID: <255316.rc1328950686@nixpkgs.nixlore.dev>
In-Reply-To: <255316.rc1328023836@nixpkgs.nixlore.dev>
References: <255316@nixpkgs.nixlore.dev> <255316.rc1328023836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255316#discussion_r1328950686
X-GitHub-Login: sheeaza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1629,6 +1629,17 @@ self: super: {
> [...]
> +    buildInputs = [ python3 ];
> +    # rm */build/ to prevent dependencies on gcc
> +    # strip the *.so to keep files small
> +    buildPhase = ''
> +      patchShebangs .
> +      ./install.sh
> +      rm autoload/leaderf/fuzzyMatch_C/build/ -r
> +      find ./ -type f -name '*.so' -exec strip '{}' \; 2>/dev/null

Ok, it seems I take something wrong, there do exist $out dir, I have updated my patch to this.
```nix
    buildPhase = ''
      patchShebangs .
      ./install.sh
      rm autoload/leaderf/fuzzyMatch_C/build/ -r
    '';
    stripDebugList = [ "autoload/leaderf/python" ];
  };
```
And I also check the *.so size is reduced from 80k to 30k, as expect.
