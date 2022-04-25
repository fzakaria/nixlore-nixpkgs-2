From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vivisect: unbreak on python3
Date: Mon, 25 Apr 2022 15:48:11 +0000
Message-ID: <170237.rc857777563@nixpkgs.nixlore.dev>
In-Reply-To: <170237.patch.ef0d40db01c1@nixpkgs.nixlore.dev>
References: <170237@nixpkgs.nixlore.dev> <170237.patch.ef0d40db01c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170237#discussion_r857777563
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vivisect/default.nix b/pkgs/development/python-modules/vivisect/default.nix
> @@ -2,32 +2,56 @@
> [...]
> +
>    propagatedBuildInputs = [
>      pyasn1
>      pyasn1-modules
>      cxxfilt
>      msgpack
>      pycparser
> +  ] ++ lib.optionals (withGui) passthru.extras-require.gui;

@jonringer It is used here. Since vivisect is also used as a library it makes sense to make this separation. Could also imagine dropping flag in favor of using `overridePythonAttrs (oldAttrs: { propagatedBuildInputs = oldAttrs.propagatedBuildInputs ++ oldAttrs.passthru.extras-require.gui; })`.
