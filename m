From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] ffmpeg_3 -> ffmpeg patches
Date: Fri, 30 Apr 2021 01:57:18 +0000
Message-ID: <120802.rc623534197@nixpkgs.nixlore.dev>
In-Reply-To: <120802.patch.e44606ff470b@nixpkgs.nixlore.dev>
References: <120802@nixpkgs.nixlore.dev> <120802.patch.e44606ff470b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120802#discussion_r623534197
X-GitHub-Login: SuperSandro2000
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

```suggestion
    binPath = ''
       wrapProgram $out/bin/dvdstyler --prefix PATH ":" "${makeBinPath [ cdrtools dvdauthor dvdplusrwtools ];}"
```
