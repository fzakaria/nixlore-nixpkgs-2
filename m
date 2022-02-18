From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustdesk: init at 1.1.8
Date: Fri, 18 Feb 2022 22:50:11 +0000
Message-ID: <160782.rc810386404@nixpkgs.nixlore.dev>
In-Reply-To: <160782.patch.681fdf81b6e6@nixpkgs.nixlore.dev>
References: <160782@nixpkgs.nixlore.dev> <160782.patch.681fdf81b6e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160782#discussion_r810386404
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/rustdesk/default.nix b/pkgs/applications/networking/remote/rustdesk/default.nix
> @@ -0,0 +1,122 @@
> [...]
> +
> +  # Checks require an active X display.
> +  doCheck = false;
> +
> +  # Add static ui resources and libsciter to same folder as binary so that it
> +  # can find them.
> +  postInstall = ''
> +    ln -s ${libsciter}/lib/libsciter-gtk.so $out/bin/

I think we should move the executable to a seperate directory (something like `$out/lib`), and include this library there. That way we can create a wrapper to `$out/bin/rustdesk`, while `$out/bin` doesn't get polluted. Something like:
```suggestion
    mkdir -p $out/lib/rustdesk
    
    # so needs to be next to the executable
    mv $out/bin/rustdesk $out/lib/rustdesk
    ln -s ${libsciter}/lib/libsciter-gtk.so $out/lib/rustdesk
    
    makeWrapper $out/lib/rustdesk/rustdesk $out/bin/rustdesk \
      --run "cd $out/share"
```
