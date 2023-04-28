From: "LuisChDev" <LuisChDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nordvpn: init at 3.15.5
Date: Fri, 28 Apr 2023 23:09:30 +0000
Message-ID: <220616.rc1180872844@nixpkgs.nixlore.dev>
In-Reply-To: <220616.rc1176621968@nixpkgs.nixlore.dev>
References: <220616@nixpkgs.nixlore.dev> <220616.rc1176621968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220616#discussion_r1180872844
X-GitHub-Login: LuisChDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nordvpn/default.nix b/pkgs/applications/networking/nordvpn/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +      dpkg --fsys-tarfile $src | tar --extract
> +      runHook postUnpack
> +    '';
> +
> +    installPhase = ''
> +      runHook preInstall
> +      mv usr/ $out/
> +      mv var/ $out/

there is a bunch of files in `/var/lib/nordvpn` including a public key, which are assumed by the daemon to be in this folder.
