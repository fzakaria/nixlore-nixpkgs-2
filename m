From: "oluceps" <oluceps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuic: init at 1.0.0
Date: Mon, 19 Jun 2023 09:44:37 +0000
Message-ID: <238489.rc1233802293@nixpkgs.nixlore.dev>
In-Reply-To: <238489.rc1233784731@nixpkgs.nixlore.dev>
References: <238489@nixpkgs.nixlore.dev> <238489.rc1233784731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238489#discussion_r1233802293
X-GitHub-Login: oluceps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tuic/default.nix b/pkgs/tools/networking/tuic/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +      mainProgram = name;
> +      maintainers = with maintainers; [ oluceps ];
> +    };
> +  };
> +in
> +{
> +  server = buildTUIC "tuic-server";
> +  client = buildTUIC "tuic-client";

Upstream uses different tags for server & client: https://github.com/EAimTY/tuic/tags, It may be a little bit weird if packaging the server and client in a single package and setting only the server or client tag in `src`.
