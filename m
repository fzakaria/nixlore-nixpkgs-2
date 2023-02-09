From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gimme-aws-creds: init at 2.5.0
Date: Thu, 09 Feb 2023 20:52:55 +0000
Message-ID: <206598.rc1102012601@nixpkgs.nixlore.dev>
In-Reply-To: <206598.patch.d72c372c0c65@nixpkgs.nixlore.dev>
References: <206598@nixpkgs.nixlore.dev> <206598.patch.d72c372c0c65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206598#discussion_r1102012601
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/gimme-aws-creds/default.nix b/pkgs/tools/admin/gimme-aws-creds/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +        ];
> +        pythonImportsCheck = [ "okta" ];
> +        doCheck = false; # no tests were included with this version
> +      });
> +    };
> +  };
> +in
> +with py.pkgs; buildPythonApplication rec {

`with` can be tricky. It is usually best to sope it as narrowly as possible. Maybe instead directly on the "*(b|B)uildInputs" attributes, at least that is how I usually see it.
