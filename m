From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: install from release tarball
Date: Sat, 09 Oct 2021 20:21:22 +0000
Message-ID: <140921.rc725532551@nixpkgs.nixlore.dev>
In-Reply-To: <140921.rc725463230@nixpkgs.nixlore.dev>
References: <140921@nixpkgs.nixlore.dev> <140921.rc725463230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140921#discussion_r725532551
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix b/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix
> @@ -1,28 +1,57 @@
> [...]
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/opt/tutanota-desktop \
> +             $out/share/${pname} \
> +             $out/share/applications \
> +             $out/share/icons
> +
> +    cp -r ./* $out/opt/tutanota-desktop

I followed your instructions here. I think this would need a check, just to make sure it looks fine. I used `cp` to copy whole directories and `install` for single files. As it is the first time using `install`, not sure if I'm doing it right.
