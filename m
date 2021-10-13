From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.replay: init at 1.2.0
Date: Wed, 13 Oct 2021 19:01:15 +0000
Message-ID: <141065.rc728364882@nixpkgs.nixlore.dev>
In-Reply-To: <141065.patch.1885b92dfb45@nixpkgs.nixlore.dev>
References: <141065@nixpkgs.nixlore.dev> <141065.patch.1885b92dfb45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141065#discussion_r728364882
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/plugins/replay.nix b/pkgs/shells/fish/plugins/replay.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jorgebucaran";
> +    repo = "replay.fish";
> +    rev = version;
> +    sha256 = "sha256-Q/9YVdiRSJw1SdcfQv2h7Lj6EyFustRk+kmh1eRRQ6k=";
> +  };
> +
> +  checkPlugins = [ fishtape ];

This should fix the issue
```suggestion
  checkFunctionDirs = [ "functions" ];
  checkPlugins = [ fishtape ];
```
