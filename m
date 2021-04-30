From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] phosh: init at 0.10.2
Date: Fri, 30 Apr 2021 04:44:11 +0000
Message-ID: <121226.rc623598700@nixpkgs.nixlore.dev>
In-Reply-To: <121226.rc623584176@nixpkgs.nixlore.dev>
References: <121226@nixpkgs.nixlore.dev> <121226.rc623584176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121226#discussion_r623598700
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/phosh/default.nix b/pkgs/applications/window-managers/phosh/default.nix
> @@ -0,0 +1,158 @@
> [...]
> +  postFixup = ''
> +    mkdir -p $out/share/wayland-sessions
> +    ln -s $out/share/applications/sm.puri.Phosh.desktop $out/share/wayland-sessions/
> +    # The OSK0.desktop points to a dummy stub that's not needed
> +    rm $out/share/applications/sm.puri.OSK0.desktop
> +  '';
> +
> +  passthru = {

Heh, this is indeed messy. Fixed.
