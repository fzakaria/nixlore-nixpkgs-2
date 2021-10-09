From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: install from release tarball
Date: Sat, 09 Oct 2021 19:10:18 +0000
Message-ID: <140921.rc725525154@nixpkgs.nixlore.dev>
In-Reply-To: <140921.rc725462266@nixpkgs.nixlore.dev>
References: <140921@nixpkgs.nixlore.dev> <140921.rc725462266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140921#discussion_r725525154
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

Unfortunately, this is not working as intended, as it is not pointing to the same hash directory. Let me explain:
 
It currently built `d6j1j0v2ncwhs641z5zaf5lh76y14a31-tutanota-desktop-3.88.4`, but the content of the `.desktop` file points to `yzfrysg2r2d121g77i8sss48zx7hmh0f-tutanota-desktop.desktop`.
