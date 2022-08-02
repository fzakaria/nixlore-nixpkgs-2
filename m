From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iaito: 5.7.0 -> 5.7.2
Date: Tue, 02 Aug 2022 03:11:52 +0000
Message-ID: <184625.rc935074996@nixpkgs.nixlore.dev>
In-Reply-To: <184625.rc934969787@nixpkgs.nixlore.dev>
References: <184625@nixpkgs.nixlore.dev> <184625.rc934969787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184625#discussion_r935074996
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/iaito/default.nix b/pkgs/tools/security/iaito/default.nix
> @@ -1,61 +1,65 @@
> [...]
> +    install -m644 -Dt $out/share/metainfo $src/src/org.radare.iaito.appdata.xml
>  
>      runHook postInstall
>    '';
>  
> -  passthru.updateScript = nix-update-script {
> -    attrPath = pname;
> -  };

I (and others) disagree. Specifically, when this was brought up last week, Ryan [said](https://github.com/NixOS/nixpkgs/pull/182549#discussion_r928309115):

> I think it is still good practice to have an passthru.updateScript because it documents how to update it, gives more control to the maintainers, and is potentially useful for other tools too.

However, I don't think it's very productive to continue going back and forth on this, so I'll drop it.
