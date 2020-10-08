From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-horizon-client: init at 2006
Date: Thu, 08 Oct 2020 04:08:01 +0000
Message-ID: <96849.rc501436589@nixpkgs.nixlore.dev>
In-Reply-To: <96849.rc501335243@nixpkgs.nixlore.dev>
References: <96849@nixpkgs.nixlore.dev> <96849.rc501335243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96849#discussion_r501436589
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/vmware-horizon-client/default.nix b/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +      mkdir ext $out
> +      find ${sysArch} -type f -print0 | xargs -0n1 tar -Cext --strip-components=1 -xf
> +      mv ext/bin ext/lib ext/share "$out"/
> +
> +      rm -f "$out/lib/vmware/gcc/libstdc++.so.6"
> +
> +      makeWrapper "$out/bin/vmware-view" "$out/bin/vmware-view_wrapper" \
> +          --set GTK_THEME Adwaita \

I added comments describing why the two workarounds are present.

The library deletion is because the launch script tries to use its own bundled version of libstdc++ if it does not detect a new enough version already present. Frankly, the version check is a little hacky, and it's distro-specific and fails on NixOS. The bundled version causes issues, and ours works fine.

As for the theme issue, basically its pretty easy to screw up the UI by changing themes, even Adwaita-dark: https://communities.vmware.com/thread/623875
