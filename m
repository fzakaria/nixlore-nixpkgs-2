From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmux-thumbs: init at 0.7.1
Date: Fri, 04 Mar 2022 13:53:02 +0000
Message-ID: <162121.rc819586706@nixpkgs.nixlore.dev>
In-Reply-To: <162121.patch.23554630946f@nixpkgs.nixlore.dev>
References: <162121@nixpkgs.nixlore.dev> <162121.patch.23554630946f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162121#discussion_r819586706
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/tmux-thumbs/default.nix b/pkgs/misc/tmux-plugins/tmux-thumbs/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = pluginName;
> +    rev = version;
> +    sha256 = "sha256-PH1nscmVhxJFupS7dlbOb+qEwG/Pa/2P6XFIbR/cfaQ=";
> +  };
> +  patches = [ ./fix.patch ];
> +  postInstall = ''
> +    substituteInPlace $target/tmux-thumbs.sh --replace '@@tmux-thumbs-binary@@' '${thumbs}/bin/tmux-thumbs'
> +  '';

Please combine this like https://github.com/NixOS/nixpkgs/blob/51ceca24be1958d2ab9385b3d56162658a5c98cd/pkgs/applications/audio/curseradio/default.nix#L20-L25
