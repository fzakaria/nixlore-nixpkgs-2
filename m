From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pritunl-client: refactor, add service and electron app
Date: Thu, 22 Jun 2023 13:40:54 +0000
Message-ID: <238857.rc1238548233@nixpkgs.nixlore.dev>
In-Reply-To: <238857.rc1238540373@nixpkgs.nixlore.dev>
References: <238857@nixpkgs.nixlore.dev> <238857.rc1238540373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238857#discussion_r1238548233
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pritunl-client/default.nix b/pkgs/tools/networking/pritunl-client/default.nix
> @@ -1,27 +1,144 @@
> [...]
> +
> +    nativeBuildInputs = [makeWrapper];
> +
> +    buildInputs = [
> +      coreutils
> +      which
> +      gnused
> +      gnugrep

They're used by the `openvpn` hook scripts written by Pritunl. You can see `buildInputs` being passed to `openvpn-wrapper`
