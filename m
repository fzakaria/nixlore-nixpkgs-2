From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gems: Added mime info path for mimemagic
Date: Fri, 26 Mar 2021 16:00:54 +0000
Message-ID: <117702.rc602410527@nixpkgs.nixlore.dev>
In-Reply-To: <117702.patch.cba7c22f6151@nixpkgs.nixlore.dev>
References: <117702@nixpkgs.nixlore.dev> <117702.patch.cba7c22f6151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117702#discussion_r602410527
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
> @@ -379,6 +379,10 @@ in
>      '';
>    };
>  
> +  mimemagic = attrs: {
> +    FREEDESKTOP_MIME_TYPES_PATH="${shared-mime-info}";

```suggestion
    FREEDESKTOP_MIME_TYPES_PATH="${shared-mime-info}/share/mime/packages/freedesktop.org.xml";
```

According to https://github.com/mimemagicrb/mimemagic#dependencies it should point to the xml file but I did not test this.
