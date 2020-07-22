From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.sponsorblock: init
Date: Wed, 22 Jul 2020 07:34:48 +0000
Message-ID: <92507.rc458593513@nixpkgs.nixlore.dev>
In-Reply-To: <92507.patch.1d18e3502361@nixpkgs.nixlore.dev>
References: <92507@nixpkgs.nixlore.dev> <92507.patch.1d18e3502361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92507#discussion_r458593513
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/sponsorblock.nix b/pkgs/applications/video/mpv/scripts/sponsorblock.nix
> @@ -0,0 +1,52 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace sponsorblock.lua \
> +      --replace "python3" "${python3}/bin/python3" \
> +      --replace 'mp.find_config_file("scripts")' "\"$out/share/mpv/scripts\""
> +  '';
> +
> +  # Usage:
> +  # pkgs.mpv-with-scripts.override {

Note that `mpv-with-scripts` is in `aliases.nix`, so it looks to be deprecated. If you look at the git logs for that alias, there used to be a warning thrown when it was used. (That warning was removed for causing ofborg to fail to evaluate)

Also, the current example doesn't evaluate for me: `value is a string with context while a set was expected`

 I believe the correct example here should be:
```
pkgs.wrapMpv pkgs.mpv-unwrapped { scripts = [ pkgs.mpvScripts.sponsorblock ]; }
```
and you should add `passthru.scriptName = "sponsorblock.lua";` to this derivation as well.
