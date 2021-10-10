From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: install from release tarball
Date: Sun, 10 Oct 2021 23:33:41 +0000
Message-ID: <140921.rc725717305@nixpkgs.nixlore.dev>
In-Reply-To: <140921.rc725678365@nixpkgs.nixlore.dev>
References: <140921@nixpkgs.nixlore.dev> <140921.rc725678365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140921#discussion_r725717305
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix b/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix
> @@ -1,28 +1,57 @@
> [...]
> +      install -Dm644 $icon $path
> +    done
>  
> -  extraInstallCommands = ''
> -    mv $out/bin/${name} $out/bin/${pname}
> +    makeWrapper ${electron}/bin/electron \
> +      $out/bin/tutanota-desktop \
> +      --add-flags $out/share/${pname}/resources/app.asar \

Fixed
