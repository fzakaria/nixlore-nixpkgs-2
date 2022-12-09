From: "ja0nz" <ja0nz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: 0.9.15 -> 0.9.16
Date: Fri, 09 Dec 2022 12:57:15 +0000
Message-ID: <202741.c1344278345@nixpkgs.nixlore.dev>
In-Reply-To: <202741@nixpkgs.nixlore.dev>
References: <202741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202741#issuecomment-1344278345
X-GitHub-Login: ja0nz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wireplumber module seems broken upstream on a multiple monitors setup. See https://github.com/Alexays/Waybar/issues/1852

For the moment I "fixed" it with this overlay:
```nix
waybarOverlay = self: super: {
    waybar = super.waybar.override { wireplumberSupport = false; };
};
```
