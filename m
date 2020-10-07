From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-horizon-client: init at 2006
Date: Wed, 07 Oct 2020 22:02:11 +0000
Message-ID: <96849.rc501335243@nixpkgs.nixlore.dev>
In-Reply-To: <96849.patch.365368035c18@nixpkgs.nixlore.dev>
References: <96849@nixpkgs.nixlore.dev> <96849.patch.365368035c18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96849#discussion_r501335243
X-GitHub-Login: kevincox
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

Why is this required? If possible could you link a public bug report or some other documentation of this issue? Or at least a comment?
