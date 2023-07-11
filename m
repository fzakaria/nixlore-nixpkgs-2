From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloodhound: init at 4.3.1
Date: Tue, 11 Jul 2023 12:19:00 +0000
Message-ID: <242534.rc1259652217@nixpkgs.nixlore.dev>
In-Reply-To: <242534.rc1258408596@nixpkgs.nixlore.dev>
References: <242534@nixpkgs.nixlore.dev> <242534.rc1258408596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242534#discussion_r1259652217
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/bloodhound/default.nix b/pkgs/applications/misc/bloodhound/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +, xdg-utils
> +, xorg
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "bloodhound";
> +  version = "4.3.1";
> +
> +  src = fetchurl {

`fetchurl` is fine to use for archives, the archive will just be unpacked in `unpackPhase`. I do not think there is any consensus about which is better. The main difference is that `fetchzip` extracts the archive into the store so there might be many small reads when copying it over to the build directory. But for most derivations, it probably is not an issue.
