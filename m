From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: init at 1.1.8
Date: Sat, 19 Feb 2022 00:42:28 +0000
Message-ID: <160782.rc810417126@nixpkgs.nixlore.dev>
In-Reply-To: <160782.patch.681fdf81b6e6@nixpkgs.nixlore.dev>
References: <160782@nixpkgs.nixlore.dev> <160782.patch.681fdf81b6e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160782#discussion_r810417126
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/rustdesk/default.nix b/pkgs/applications/networking/remote/rustdesk/default.nix
> @@ -0,0 +1,112 @@
> [...]
> +    genericName = "Remote Desktop";
> +    categories = "Network";
> +  };
> +
> +  # Add static ui resources and libsciter to same folder as binary so that it
> +  # can find them.
> +  postInstall = ''
> +    mkdir -p $out/lib/rustdesk

You could create all the paths we need here, just to save a line below:
```suggestion
    mkdir -p $out/{share,lib/rustdesk}
```
