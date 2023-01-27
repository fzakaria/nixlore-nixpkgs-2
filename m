From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cilium: init at 1.12.5
Date: Fri, 27 Jan 2023 00:41:35 +0000
Message-ID: <211457.rc1088478320@nixpkgs.nixlore.dev>
In-Reply-To: <211457.patch.3f93c05ed515@nixpkgs.nixlore.dev>
References: <211457@nixpkgs.nixlore.dev> <211457.patch.3f93c05ed515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211457#discussion_r1088478320
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/cilium/default.nix b/pkgs/tools/networking/cilium/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ldflags = [
> +    "-s" "-w"
> +    "-X main.Version=${version}"
> +    "-X main.Commit=${version}"
> +    "-X main.Program=cilium"
> +  ];
> +
> +  inherit subPackages;

Shall we just build them all together, and put them into separate outputs?
