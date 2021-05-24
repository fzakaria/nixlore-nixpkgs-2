From: "pmenke-de" <pmenke-de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: init at 3.07.1
Date: Mon, 24 May 2021 16:06:20 +0000
Message-ID: <124181.rc638079361@nixpkgs.nixlore.dev>
In-Reply-To: <124181.rc637814833@nixpkgs.nixlore.dev>
References: <124181@nixpkgs.nixlore.dev> <124181.rc637814833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124181#discussion_r638079361
X-GitHub-Login: pmenke-de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/sdrplay/default.nix b/pkgs/applications/radio/sdrplay/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    else throw "unsupported architecture";
> +in
> +stdenv.mkDerivation rec {
> +  name = "sdrplay";
> +  version = "3.07.1";
> +
> +  # soapysdrplay also needs to full so name
> +  soName = "libsdrplay_api.so." + lib.concatStringsSep "." (lib.take 2 (builtins.splitVersion version));

Taking some inspiration from the sdrplay2 implementation of @lasandell i was able elide this property completely :smile: 
I have yet to understand how this pkg-config automagic works though.
