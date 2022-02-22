From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: init at 1.1.8
Date: Tue, 22 Feb 2022 16:00:07 +0000
Message-ID: <160782.rc812102170@nixpkgs.nixlore.dev>
In-Reply-To: <160782.patch.681fdf81b6e6@nixpkgs.nixlore.dev>
References: <160782@nixpkgs.nixlore.dev> <160782.patch.681fdf81b6e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160782#discussion_r812102170
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/rustdesk/default.nix b/pkgs/applications/networking/remote/rustdesk/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +    icon = pname;
> +    desktopName = "RustDesk";
> +    comment = "Yet another remote desktop software";
> +    genericName = "Remote Desktop";
> +    categories = "Network";
> +  };
> +
> +  desktopItems = [ desktopItem ];

You could do this without creating the `desktopItem` attribute:
```suggestion
  desktopItems = [ (makeDesktopItem {
    name = "restdesk";
    exec = meta.mainProgram;
    icon = "rustdesk";
    desktopName = "RustDesk";
    comment = "Yet another remote desktop software";
    genericName = "Remote Desktop";
    categories = "Network";
  }) ];
```
I would also advice not to use `pname` but instead just typing it out, just to make it a bit more readable.
