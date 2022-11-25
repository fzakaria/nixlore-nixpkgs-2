From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashrat: init at 1.15
Date: Fri, 25 Nov 2022 17:00:33 +0000
Message-ID: <198633.rc1032607009@nixpkgs.nixlore.dev>
In-Reply-To: <198633.patch.badc84b69e4b@nixpkgs.nixlore.dev>
References: <198633@nixpkgs.nixlore.dev> <198633.patch.badc84b69e4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198633#discussion_r1032607009
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/hashrat/default.nix b/pkgs/tools/security/hashrat/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ColumPaget";
> +    repo = "Hashrat";
> +    rev = "v${version}";
> +    hash = "sha256-+3IPCJS++7CE0ZrJb62LCRrAn2J4uCF3a1oOzDoOW0w=";
> +  };
> +
> +  configureFlags = [ "--enable-xattr" ];

Does removing this for darwin make it build? Otherwise just mark it broken or change platform if upstream has no darwin support.
