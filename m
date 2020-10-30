From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plata-theme: 0.9.8 -> 0.9.9
Date: Fri, 30 Oct 2020 21:04:25 +0000
Message-ID: <101093.rc515382242@nixpkgs.nixlore.dev>
In-Reply-To: <101093.patch.d212d1958191@nixpkgs.nixlore.dev>
References: <101093@nixpkgs.nixlore.dev> <101093.patch.d212d1958191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101093#discussion_r515382242
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/plata/default.nix b/pkgs/data/themes/plata/default.nix
> @@ -42,13 +40,12 @@ stdenv.mkDerivation rec {
>    ++ stdenv.lib.optionals mateSupport [ gtk3 marco ]
>    ++ stdenv.lib.optional telegramSupport zip;
>  
> -  buildInputs = [
> -    gdk-pixbuf
> -    librsvg

From reading https://gitlab.com/tista500/plata-theme#installation-from-git-source, I would expect librsvg to be needed for generating images or something. So it should probably go to `nativeBuildInputs`.

But here it looks like gdk-pixbuf is needed as a library: https://gitlab.com/tista500/plata-theme/-/blob/1dd0953f1d6a35777388d39f46e2428c038042be/configure.ac#L42
