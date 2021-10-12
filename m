From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: install from release tarball
Date: Tue, 12 Oct 2021 14:36:30 +0000
Message-ID: <140921.rc727203704@nixpkgs.nixlore.dev>
In-Reply-To: <140921.rc727048676@nixpkgs.nixlore.dev>
References: <140921@nixpkgs.nixlore.dev> <140921.rc727048676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140921#discussion_r727203704
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix b/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix
> @@ -1,28 +1,54 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin $out/opt/tutanota-desktop $out/share/tutanota-desktop
> +
> +    cp -r ./ $out/opt/tutanota-desktop
> +    cp -r $out/opt/tutanota-desktop/{locales,resources} $out/share/tutanota-desktop

Just tested moving them and no issues so far. Marking as resolved.
