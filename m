From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] chrome-remote-desktop: init at unstable-2022-02-03
Date: Wed, 25 Jan 2023 22:53:37 +0000
Message-ID: <157962.rc1087265848@nixpkgs.nixlore.dev>
In-Reply-To: <157962.patch.97198da17c3a@nixpkgs.nixlore.dev>
References: <157962@nixpkgs.nixlore.dev> <157962.patch.97198da17c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157962#discussion_r1087265848
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/chrome-remote-desktop/default.nix b/pkgs/applications/networking/remote/chrome-remote-desktop/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +      wayland
> +    ];
> +  in ''
> +        for i in $out/$replacePrefix/{chrome-remote-desktop-host,start-host,native-messaging-host,remote-assistance-host,user-session}; do
> +          sed -i "s|$replacePrefix|$replaceTarget|g" $i
> +          patchelf --set-rpath "${libPath}" $i
> +          patchelf --set-interpreter ${glibc}/lib/ld-linux-x86-64.so.2 $i
> +        done

We intend with 2 spaces in nix files.
