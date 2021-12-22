From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDotnetModule: restore and build testProjectFile
Date: Wed, 22 Dec 2021 13:55:52 +0000
Message-ID: <151468.rc773904822@nixpkgs.nixlore.dev>
In-Reply-To: <151468.rc773867510@nixpkgs.nixlore.dev>
References: <151468@nixpkgs.nixlore.dev> <151468.rc773867510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151468#discussion_r773904822
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jackett/default.nix b/pkgs/servers/jackett/default.nix
> @@ -1,32 +1,43 @@
> [...]
> +
> +  postFixup = if (!stdenv.isDarwin) then ''
>      # Legacy
>      ln -s $out/bin/jackett $out/bin/Jackett
> +  '' else ''
> +    # For compatibility
> +    ln -s $out/bin/Jackett $out/bin/jackett
>    '';

Sounds good, ill keep the alias for now as im not sure if anything depends on it.
