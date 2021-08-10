From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] betterlockscreen 3.2.0 -> 4.0.0
Date: Tue, 10 Aug 2021 19:00:48 +0000
Message-ID: <133404.rc686244095@nixpkgs.nixlore.dev>
In-Reply-To: <133404.patch.7a41b20ddbb7@nixpkgs.nixlore.dev>
References: <133404@nixpkgs.nixlore.dev> <133404.patch.7a41b20ddbb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133404#discussion_r686244095
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/betterlockscreen/default.nix b/pkgs/misc/screensavers/betterlockscreen/default.nix
> @@ -20,18 +34,22 @@ stdenv.mkDerivation rec {
> [...]
>      in ''
> +      runHook preInstall
> +
>        mkdir -p $out/bin
>        cp betterlockscreen $out/bin/betterlockscreen
>        wrapProgram "$out/bin/betterlockscreen" --prefix PATH : "$out/bin:${PATH}"
> +
> +      runHook preInstall

```suggestion
      runHook postInstall
```
