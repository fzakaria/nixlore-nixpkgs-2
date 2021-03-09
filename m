From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.spotifyd: fixed file not found error
Date: Tue, 09 Mar 2021 01:44:36 +0000
Message-ID: <115462.rc589877685@nixpkgs.nixlore.dev>
In-Reply-To: <115462.patch.d9380149ad38@nixpkgs.nixlore.dev>
References: <115462@nixpkgs.nixlore.dev> <115462.patch.d9380149ad38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115462#discussion_r589877685
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/spotifyd.nix b/nixos/modules/services/audio/spotifyd.nix
> @@ -27,6 +27,7 @@ in
>        wantedBy = [ "multi-user.target" ];
>        after = [ "network-online.target" "sound.target" ];
>        description = "spotifyd, a Spotify playing daemon";
> +      environment.SHELL = "/bin/sh";

I think `"${pkgs.runtimeShell}/bin/sh"` would be more appropriate. But I'm not sure.
