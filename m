From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add Vosk offline speech recognition service
Date: Tue, 16 Aug 2022 13:19:40 +0000
Message-ID: <186917.rc946768627@nixpkgs.nixlore.dev>
In-Reply-To: <186917.patch.02895c2fb7a5@nixpkgs.nixlore.dev>
References: <186917@nixpkgs.nixlore.dev> <186917.patch.02895c2fb7a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186917#discussion_r946768627
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11790,6 +11790,11 @@ with pkgs;
>  
>    vorbisgain = callPackage ../tools/misc/vorbisgain { };
>  
> +  vosk = callPackage ../tools/audio/vosk { };
> +  voskModels = recurseIntoAttrs (callPackage ../tools/audio/vosk/models.nix { });

I would move this under passthru.models of vosk.
