From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mpvScripts: use stdenvNoCC and misc. cleanup
Date: Tue, 20 Apr 2021 21:50:47 +0000
Message-ID: <119968.rc617057254@nixpkgs.nixlore.dev>
In-Reply-To: <119968.patch.ab7032446922@nixpkgs.nixlore.dev>
References: <119968@nixpkgs.nixlore.dev> <119968.patch.ab7032446922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119968#discussion_r617057254
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/convert.nix b/pkgs/applications/video/mpv/scripts/convert.nix
> @@ -30,14 +30,16 @@ stdenv.mkDerivation {
> [...]
> -    maintainers = [ lib.maintainers.Profpatsch ];
> +    maintainers = [ maintainers.Profpatsch ];
>      longDescription = ''
>        When this script is loaded into mpv, you can hit Alt+W to mark the beginning
>        and Alt+W again to mark the end of the clip. Then a settings window opens.
>      '';
> +    license = licenses.unfree;
> +    broken = true;

```suggestion
    # script crashes mpv. See https://github.com/NixOS/nixpkgs/issues/113202
    broken = true;
```
