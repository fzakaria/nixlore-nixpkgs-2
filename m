From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deemix: init at 2.0.16
Date: Tue, 12 Jan 2021 21:53:47 +0000
Message-ID: <108942.rc556120123@nixpkgs.nixlore.dev>
In-Reply-To: <108942.rc554565091@nixpkgs.nixlore.dev>
References: <108942@nixpkgs.nixlore.dev> <108942.rc554565091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108942#discussion_r556120123
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deezer-py/default.nix b/pkgs/development/python-modules/deezer-py/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  doCheck = false; # tcp: protocol not found
> +
> +  meta = with lib; {
> +    description = "A wrapper for all Deezer's APIs";
> +    homepage = "https://git.rip/RemixDev/deezer-py";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ luc65r ];
> +    platforms = platforms.all;

Even though this may be the case, I feel like `platforms` should be set explicitly in all packages so that, when using plain `stdenv.mkDerivation` (or any wrapper that doesn't automagically set `platforms`), people don't forget to set it. The [manual states that "Platforms should be set"](https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-new-packages) (admittedly for the purpose of getting cached by Hydra).

If somebody who is new to Nixpkgs bases their package on something that is `buildPythonPackage` or `buildGoModule` (but doesn't use a wrapper like those), they might not see `platforms` getting set and do the same, and (if uncaught) end up wondering why their package isn't being substituted.

(EDIT: Do note that I am the one who "minimized" this comment and marked it off-topic, not any third party.)
