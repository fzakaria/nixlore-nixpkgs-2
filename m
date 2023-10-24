From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanzaboote-stub: init at 0.3.0
Date: Tue, 24 Oct 2023 09:34:10 +0000
Message-ID: <231951.rc1369880883@nixpkgs.nixlore.dev>
In-Reply-To: <231951@nixpkgs.nixlore.dev>
References: <231951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231951#discussion_r1369880883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/lanzaboote/tool.nix b/pkgs/tools/system/lanzaboote/tool.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ];
> +
> +  postInstall = ''
> +    # Clean PATH to only contain what we need to do objcopy.
> +    # This is still an unwrapped lanzaboote tool lacking of the
> +    # UEFI stub location.
> +    mv $out/bin/lzbt $out/bin/lzbt-unwrapped
> +    makeWrapper $out/bin/lzbt-unwrapped $out/bin/lzbt \

Shouldn't we use wrapProgram here?
