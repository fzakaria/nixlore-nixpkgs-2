From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volctl: 0.6.3 -> 0.8.0
Date: Mon, 30 Nov 2020 19:51:28 +0000
Message-ID: <105193.rc532860976@nixpkgs.nixlore.dev>
In-Reply-To: <105193.patch.76ea74b98200@nixpkgs.nixlore.dev>
References: <105193@nixpkgs.nixlore.dev> <105193.patch.76ea74b98200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105193#discussion_r532860976
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/volctl/default.nix b/pkgs/tools/audio/volctl/default.nix
> @@ -1,43 +1,49 @@
> [...]
> -  buildInputs = [
> -    glib
> -    gtk3
> -    libpulseaudio
> -  ];
> -
> -  pythonPath = with python3.pkgs; [
> +  propagatedBuildInputs = [ pango gtk3 ] ++ (with python3Packages; [

Why use `propagatedBuildInputs` instead of `buildInputs`? As I understand, `propagatedBuildInputs` would be interesting if there were other packages depending on this one, and we want to propagate the dependencies automatically to them.

Isn't `pythonPath` more appropriate to indicate Python dependencies, instead of `propagatedBuildInputs`?
