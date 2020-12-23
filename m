From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volctl: 0.6.3 -> 0.8.0
Date: Wed, 23 Dec 2020 19:36:12 +0000
Message-ID: <105193.rc548171116@nixpkgs.nixlore.dev>
In-Reply-To: <105193.rc532860976@nixpkgs.nixlore.dev>
References: <105193@nixpkgs.nixlore.dev> <105193.rc532860976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105193#discussion_r548171116
X-GitHub-Login: SuperSandro2000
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

They are not linked against anything so buildInputs are not propagated.

This package is complicated and pythonPath did for some reason not work when debugging.
