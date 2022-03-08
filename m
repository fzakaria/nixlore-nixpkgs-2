From: "ghostbuster91" <ghostbuster91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmux-thumbs: init at 0.7.1
Date: Tue, 08 Mar 2022 16:37:18 +0000
Message-ID: <162121.rc821851072@nixpkgs.nixlore.dev>
In-Reply-To: <162121.rc819586706@nixpkgs.nixlore.dev>
References: <162121@nixpkgs.nixlore.dev> <162121.rc819586706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162121#discussion_r821851072
X-GitHub-Login: ghostbuster91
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

Here it can be done like that because we depend on another package.
