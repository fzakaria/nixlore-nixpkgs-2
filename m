From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: *Flags convert to list from str
Date: Mon, 03 Oct 2022 18:04:39 +0000
Message-ID: <194256.rc986079891@nixpkgs.nixlore.dev>
In-Reply-To: <194256@nixpkgs.nixlore.dev>
References: <194256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194256#discussion_r986079891
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/dasher/default.nix b/pkgs/applications/accessibility/dasher/default.nix
> @@ -35,7 +35,7 @@ stdenv.mkDerivation {
>      echo "true" > build-aux/mkversion
>    '';
>  
> -  configureFlags = lib.optional (!speechSupport) "--disable-speech";
> +  configureFlags = lib.optionals (!speechSupport) [ "--disable-speech" ];

This for example is a noop change and I am not sure if we want stylistic to go that route, or not.
