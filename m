From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/seafile: init service
Date: Thu, 29 Apr 2021 22:58:37 +0000
Message-ID: <119719.rc623454823@nixpkgs.nixlore.dev>
In-Reply-To: <119719.rc621578308@nixpkgs.nixlore.dev>
References: <119719@nixpkgs.nixlore.dev> <119719.rc621578308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119719#discussion_r623454823
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/seafile-server/default.nix b/pkgs/servers/seafile-server/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "haiwen";
> +    repo = "seafile-server";
> +    rev = "v${version}-server";
> +    sha256 = "1lmp3hld3sgfjbzzv0vigpfgyrx37277wwdg2bvm5ipl9as2jga8";
> +  };
> +
> +  patches = [ ./recent-libevhtp.patch ];

Oh damn, so maybe some parts of the patch are wrong or missing.
Looking at the roadmap, the next major release might finally drop libevhtp by rewriting the file server component in Go. Until then we either need to fix the patch or ship ancient code with known vulnerabilities (like upstream does :shrug: )
