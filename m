From: "gradientvera" <gradientvera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] space-station-14-launcher: init at 0.20.5
Date: Fri, 28 Apr 2023 14:56:26 +0000
Message-ID: <222941.rc1180515108@nixpkgs.nixlore.dev>
In-Reply-To: <222941.rc1180383652@nixpkgs.nixlore.dev>
References: <222941@nixpkgs.nixlore.dev> <222941.rc1180383652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222941#discussion_r1180515108
X-GitHub-Login: gradientvera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/space-station-14-launcher/space-station-14-launcher.nix b/pkgs/games/space-station-14-launcher/space-station-14-launcher.nix
> @@ -0,0 +1,143 @@
> [...]
> +, gdk-pixbuf
> +}:
> +let
> +  version = "0.20.5";
> +  pname = "space-station-14-launcher";
> +in
> +buildDotnetModule rec {
> +  inherit pname;

Doing this would break the launcher, as `buildDotnetModule` will use this to version the built SS14.Loader assembly (which shouldn't be versioned) and then the downloaded engine assemblies won't be able to load it properly.
