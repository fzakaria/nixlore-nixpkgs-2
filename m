From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: install from release tarball
Date: Sat, 09 Oct 2021 20:20:17 +0000
Message-ID: <140921.rc725532460@nixpkgs.nixlore.dev>
In-Reply-To: <140921.rc725462266@nixpkgs.nixlore.dev>
References: <140921@nixpkgs.nixlore.dev> <140921.rc725462266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140921#discussion_r725532460
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix b/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix
> @@ -1,28 +1,57 @@
> [...]
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  desktopItem = makeDesktopItem {
> +    name = pname;
> +    exec = "tutanota-desktop";
> +    icon = "/PATH/opt/tutanota-desktop/resources/icons/logo-solo-red.png";

Found a way to set up the icons, and it works way better than pointing to the hardcoded png (also, it doesn't require the sed fix). Going to mark this as resolved.
