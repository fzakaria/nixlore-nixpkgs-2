From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] add xfce-polkit
Date: Tue, 27 Jun 2023 13:00:32 +0000
Message-ID: <240110.rc1243696995@nixpkgs.nixlore.dev>
In-Reply-To: <240110.patch.093b24893f91@nixpkgs.nixlore.dev>
References: <240110@nixpkgs.nixlore.dev> <240110.patch.093b24893f91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240110#discussion_r1243696995
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/core/xfce-polkit/default.nix b/pkgs/desktops/xfce/core/xfce-polkit/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  nativeBuildInputs = [
> +    glib
> +    pkg-config
> +  ];
> +
> +  buildInputs = [
> +    libxfce4ui
> +    gtk3

`gtk3` is probably not a direct dependency of this package?

Edit: sounds like `libxfce4ui` [should propagate `gtk3`](https://gitlab.xfce.org/xfce/libxfce4ui/-/blob/libxfce4ui-4.18.4/libxfce4ui/libxfce4ui-2.pc.in?ref_type=tags#L8) :thinking:
