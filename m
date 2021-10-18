From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cmusfm: use versiont tags, add compile options
Date: Mon, 18 Oct 2021 20:55:51 +0000
Message-ID: <142135.rc731309960@nixpkgs.nixlore.dev>
In-Reply-To: <142135.patch.8cfa20f76eab@nixpkgs.nixlore.dev>
References: <142135@nixpkgs.nixlore.dev> <142135.patch.8cfa20f76eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142135#discussion_r731309960
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cmusfm/default.nix b/pkgs/applications/audio/cmusfm/default.nix
> @@ -1,21 +1,23 @@
> [...]
>    nativeBuildInputs = [ autoreconfHook pkg-config ];
> -  buildInputs = [ curl libnotify gdk-pixbuf ];
> +  buildInputs = [ curl gdk-pixbuf ] ++ lib.optional libnotifySupport libnotify;
>  
>    meta = with lib; {
> -    description = "Last.fm and Libre.fm standalone scrobbler for the cmus music player";
> +    description =
> +      "Last.fm and Libre.fm standalone scrobbler for the cmus music player";

```suggestion
    description = "Last.fm and Libre.fm standalone scrobbler for the cmus music player";
```
