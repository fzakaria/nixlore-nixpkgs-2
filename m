From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracker: Unconditionally add checkInputs to nativeBuildInputs
Date: Sun, 09 Jan 2022 03:21:48 +0000
Message-ID: <154096.rc780729747@nixpkgs.nixlore.dev>
In-Reply-To: <154096.patch.f8fa83ff137e@nixpkgs.nixlore.dev>
References: <154096@nixpkgs.nixlore.dev> <154096.patch.f8fa83ff137e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154096#discussion_r780729747
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
> @@ -73,10 +73,10 @@ stdenv.mkDerivation rec {
> [...]
>      json-glib
>      libstemmer
> +    python3.pkgs.pygobject3
>    ];
>  
>    checkInputs = with python3.pkgs; [
> -    pygobject3
>      tappy

Looks like the check was added in https://gitlab.gnome.org/GNOME/tracker/-/commit/8569c99d2926d55419affa6c5269053d5c4dc97a. And also it appears tappy is not needed any more https://gitlab.gnome.org/GNOME/tracker/-/merge_requests/385.
