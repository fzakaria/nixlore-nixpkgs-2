From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gonic: init
Date: Tue, 27 Dec 2022 09:14:10 +0000
Message-ID: <207106.rc1057547067@nixpkgs.nixlore.dev>
In-Reply-To: <207106.rc1057346049@nixpkgs.nixlore.dev>
References: <207106@nixpkgs.nixlore.dev> <207106.rc1057346049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207106#discussion_r1057547067
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/gonic.nix b/nixos/modules/services/audio/gonic.nix
> @@ -0,0 +1,81 @@
> [...]
> +        WorkingDirectory = "/var/lib/gonic";
> +        RuntimeDirectory = "gonic";
> +        RootDirectory = "/run/gonic";
> +        ReadWritePaths = "";
> +        BindReadOnlyPaths = [
> +          # gonic can access scrobbling services
> +          "${config.environment.etc."ssl/certs/ca-certificates.crt".source}:/etc/ssl/certs/ca-certificates.crt"
> +          builtins.storeDir

ffmpeg for transcoding and mpv for jukebox. Both are inputs to the package, can we get them from that somehow?
