From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: install from release tarball
Date: Sat, 09 Oct 2021 09:38:00 +0000
Message-ID: <140921.rc725463503@nixpkgs.nixlore.dev>
In-Reply-To: <140921.patch.d148a3c59c8f@nixpkgs.nixlore.dev>
References: <140921@nixpkgs.nixlore.dev> <140921.patch.d148a3c59c8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140921#discussion_r725463503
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

What is this directory used for? Does it have to have that name?
