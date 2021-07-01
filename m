From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] development: /s/name/pname&version/
Date: Thu, 01 Jul 2021 22:04:03 +0000
Message-ID: <127003.rc662617941@nixpkgs.nixlore.dev>
In-Reply-To: <127003.rc661978463@nixpkgs.nixlore.dev>
References: <127003@nixpkgs.nixlore.dev> <127003.rc661978463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127003#discussion_r662617941
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/portaudio/default.nix b/pkgs/development/libraries/portaudio/default.nix
> @@ -1,11 +1,12 @@
> [...]
> -  name = "portaudio-190600-20161030";
> +stdenv.mkDerivation rec {
> +  pname = "portaudio";
> +  version = "190600-20161030";
>  
>    src = fetchurl {
> -    url = "http://www.portaudio.com/archives/pa_stable_v190600_20161030.tgz";
> +    url = "http://www.portaudio.com/archives/pa_stable_v${version}.tgz";

oh yes. very good that you found this little mistake. fixed it
