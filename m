From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vital: init at 1.5.5
Date: Mon, 10 Jul 2023 10:10:11 +0000
Message-ID: <242616.rc1258024888@nixpkgs.nixlore.dev>
In-Reply-To: <242616.rc1258013820@nixpkgs.nixlore.dev>
References: <242616@nixpkgs.nixlore.dev> <242616.rc1258013820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242616#discussion_r1258024888
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vital/default.nix b/pkgs/applications/audio/vital/default.nix
> @@ -0,0 +1,75 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, autoPatchelfHook
> +, makeWrapper

`makeBinaryWrapper` is just a replacement for `makeWrapper`.

Instead of creating a script, it will created a compiled binary. On Darwin system, `makeWrapper` creates some issues, while `makeBinaryWrapper` does not. This is the reason why I always advise people to use it by default.
