From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.xviewer: init at 2.8.3
Date: Sat, 30 Jan 2021 20:33:15 +0000
Message-ID: <111292.rc567311170@nixpkgs.nixlore.dev>
In-Reply-To: <111292.patch.27ee15218bb4@nixpkgs.nixlore.dev>
References: <111292@nixpkgs.nixlore.dev> <111292.patch.27ee15218bb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111292#discussion_r567311170
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/xviewer/default.nix b/pkgs/desktops/cinnamon/xviewer/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    libxml2
> +    shared-mime-info
> +    xapps
> +    lcms2
> +  ];
> +
> +  postAutoreconf = ''
> +    substituteInPlace configure --replace /usr/bin/file "${file}/bin/file"

I noticed in other builds that their `./configure` complains about `file` not being found, probably because these are missing a patch like yours. But is this patch actually necessary? (Probably, as else you wouldn't have taken the trouble to include it in the build.) Could you add a short one-line comment?
