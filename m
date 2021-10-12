From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: install from release tarball
Date: Tue, 12 Oct 2021 11:40:45 +0000
Message-ID: <140921.rc727051584@nixpkgs.nixlore.dev>
In-Reply-To: <140921.rc725463503@nixpkgs.nixlore.dev>
References: <140921@nixpkgs.nixlore.dev> <140921.rc725463503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140921#discussion_r727051584
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix b/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix
> @@ -1,28 +1,57 @@
> [...]
> +    sed -e "s|/PATH|$out|g" -i $out/share/applications/${pname}.desktop
>  
> -  extraInstallCommands = ''
> -    mv $out/bin/${name} $out/bin/${pname}
> +    makeWrapper ${electron}/bin/electron \
> +      $out/bin/tutanota-desktop \
> +      --add-flags $out/share/${pname}/resources/app.asar \
> +      --run "mkdir /tmp/tutanota" \

I meant the `/tmp/tutanota` directory. I was wondering if it was possible to use something like `mktemp` instead, but apparently not. Thanks for the explanation.
