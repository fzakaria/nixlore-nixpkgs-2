From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keydb: init at 6.3.1
Date: Thu, 10 Nov 2022 13:01:00 +0000
Message-ID: <191973.rc1019082529@nixpkgs.nixlore.dev>
In-Reply-To: <191973.rc1018727164@nixpkgs.nixlore.dev>
References: <191973@nixpkgs.nixlore.dev> <191973.rc1018727164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191973#discussion_r1019082529
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/keydb/default.nix b/pkgs/servers/nosql/keydb/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    systemd
> +    openssl
> +  ];
> +
> +  makeFlags = [
> +    "PREFIX=${placeholder "out"}"
> +    "USE_SYSTEMD=yes"
> +    "BUILD_TLS=yes"

Then the openssl dependency can be optional, only added when TLS is enabled and maybe libcurl also.
