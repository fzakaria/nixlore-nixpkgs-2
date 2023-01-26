From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos-render-docs: init, use for some manual rendering to docbook
Date: Thu, 26 Jan 2023 16:13:18 +0000
Message-ID: <212684.rc1088057063@nixpkgs.nixlore.dev>
In-Reply-To: <212684.rc1087634924@nixpkgs.nixlore.dev>
References: <212684@nixpkgs.nixlore.dev> <212684.rc1087634924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212684#discussion_r1088057063
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/default.nix b/pkgs/tools/nix/nixos-render-docs/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  pytestFlagsArray = [ "-vvrP" "tests/" ];
> +
> +  meta = with lib; {
> +    description = "Renderer for NixOS manual and option docs";
> +    license = licenses.mit;
> +    maintainers = [ ];

kind of reluctant about that, to be honest? while it is A Bit Of Code, this should definitely be the kind of thing that exists in shared owner of all docs hackers. no good if someone feels they gotta ask permission to make changes first. just like with the installer tools, if that makes sense?

(guess we could add the `docs` team here? but that's only @ryantm, which kind of defeats the point of our intent of not having explicit maintainers ...)
