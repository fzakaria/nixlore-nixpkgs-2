From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: *Flags convert to list from str
Date: Mon, 03 Oct 2022 21:29:34 +0000
Message-ID: <194256.rc986244458@nixpkgs.nixlore.dev>
In-Reply-To: <194256.rc986079891@nixpkgs.nixlore.dev>
References: <194256@nixpkgs.nixlore.dev> <194256.rc986079891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194256#discussion_r986244458
X-GitHub-Login: figsoda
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

I don't think we should include this change in this pr unless we are discouraging/deprecating `lib.optional`
