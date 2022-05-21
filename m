From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stash: init at 0.15.0
Date: Sat, 21 May 2022 18:52:38 +0000
Message-ID: <173799.rc878748824@nixpkgs.nixlore.dev>
In-Reply-To: <173799.patch.cddac052378d@nixpkgs.nixlore.dev>
References: <173799@nixpkgs.nixlore.dev> <173799.patch.cddac052378d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173799#discussion_r878748824
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/stash/default.nix b/pkgs/servers/stash/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    mkdir -p $out/bin
> +    makeWrapper "${executable}" "$out/bin/stash" \
> +      --prefix PATH ":" "${lib.makeBinPath [ ffmpeg ]}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Private video and image server";
> +    license = licenses.gpl3;

```suggestion
    license = licenses.agpl3Plus;
```
https://github.com/stashapp/stash/blob/develop/LICENSE
