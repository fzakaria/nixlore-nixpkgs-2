From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tmux-thumbs: init at 0.7.1
Date: Mon, 28 Feb 2022 01:43:47 +0000
Message-ID: <162121.rc815531310@nixpkgs.nixlore.dev>
In-Reply-To: <162121.patch.23554630946f@nixpkgs.nixlore.dev>
References: <162121@nixpkgs.nixlore.dev> <162121.patch.23554630946f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162121#discussion_r815531310
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/tmux-thumbs/default.nix b/pkgs/misc/tmux-plugins/tmux-thumbs/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    owner = "fcsonline";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "sha256-PH1nscmVhxJFupS7dlbOb+qEwG/Pa/2P6XFIbR/cfaQ=";
> +  };
> +  patches = [ ./fix.patch ];
> +  postInstall = ''
> +    substituteInPlace $target/tmux-thumbs.sh --replace '@@replace-me@@' '${pkgs.thumbs}/bin/tmux-thumbs'

```suggestion
    substituteInPlace $target/tmux-thumbs.sh --replace '@@replace-me@@' '${thumbs}/bin/tmux-thumbs'
```
