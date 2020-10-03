From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoprism: init at 2020-09-21
Date: Sat, 03 Oct 2020 22:51:08 +0000
Message-ID: <99016.rc499188184@nixpkgs.nixlore.dev>
In-Reply-To: <99016.rc496077624@nixpkgs.nixlore.dev>
References: <99016@nixpkgs.nixlore.dev> <99016.rc496077624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99016#discussion_r499188184
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/photoprism/default.nix b/pkgs/servers/web-apps/photoprism/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +  };
> +
> +in
> +stdenv.mkDerivation {
> +
> +  inherit pname version;
> +
> +  buildInputs = [

Yep. I don't think they would have any effect here.

One alternative would be to patch the default path in the source to explicitly refer to the path to the tool from nixpkgs. E.g. ffmpeg here: https://github.com/photoprism/photoprism/blob/46b9239026bae49a3ae2dbb57b0a374750d6f9e2/internal/config/filenames.go#L241

Currently, adding video files fails if I don't have `ffmpeg` in my PATH or pass it in the commandline / env vars.
