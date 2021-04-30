From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ffmpeg_3 -> ffmpeg patches
Date: Fri, 30 Apr 2021 04:02:14 +0000
Message-ID: <120802.rc623573246@nixpkgs.nixlore.dev>
In-Reply-To: <120802.rc623534197@nixpkgs.nixlore.dev>
References: <120802@nixpkgs.nixlore.dev> <120802.rc623534197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120802#discussion_r623573246
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/dvdstyler/default.nix b/pkgs/applications/video/dvdstyler/default.nix
> @@ -1,84 +1,106 @@
> [...]
> -  '';
> +  postInstall = let
> +    binPath = makeBinPath [
> +      cdrtools
> +      dvdauthor
> +      dvdplusrwtools
> +    ]; in ''
> +       wrapProgram $out/bin/dvdstyler --prefix PATH ":" "${binPath}"

I would say is preferential, and defer to the maintainer of the package. The former would be easier to edit in the future.
