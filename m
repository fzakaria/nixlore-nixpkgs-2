From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: applied rfc42 and added some additional options
Date: Mon, 08 May 2023 08:26:37 +0000
Message-ID: <226088.rc1187173348@nixpkgs.nixlore.dev>
In-Reply-To: <226088.rc1186723670@nixpkgs.nixlore.dev>
References: <226088@nixpkgs.nixlore.dev> <226088.rc1186723670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226088#discussion_r1187173348
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -530,6 +520,10 @@ in {
>        This option was removed because Syncthing now has the inotify functionality included under the name "fswatcher".
>        It can be enabled on a per-folder basis through the web interface.
>      '')
> +    (mkRenamedOptionModule [ "services" "syncthing" "extraOptions" ] [ "services" "syncthing" "settings" ])
> +    (mkRenamedOptionModule [ "services" "syncthing" "folders" ] [ "services" "syncthing" "settings" "folders" ])

I tend to think it's impossible to perform such a 'variable' rename. If indeed we won't find a way to do it, I think it'd be OK to give up on this, as anyway we rename an module option a level higher, which might trigger hopefully a second look on the documentation anyway..

Also, in anycase, it'd be nice to mention all of the changes here in the release notes.. (@Xyz00777 )
