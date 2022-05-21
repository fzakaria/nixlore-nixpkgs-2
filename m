From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stash: init at 0.15.0
Date: Sat, 21 May 2022 18:50:55 +0000
Message-ID: <173799.rc878748621@nixpkgs.nixlore.dev>
In-Reply-To: <173799.patch.cddac052378d@nixpkgs.nixlore.dev>
References: <173799@nixpkgs.nixlore.dev> <173799.patch.cddac052378d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173799#discussion_r878748621
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/stash/default.nix b/pkgs/servers/stash/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    makeWrapper "${executable}" "$out/bin/stash" \
> +      --prefix PATH ":" "${lib.makeBinPath [ ffmpeg ]}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Private video and image server";

This is kind of awkward now; I just checked what software I'm even reviewing with the stash repo. Would you mind using their official description?
