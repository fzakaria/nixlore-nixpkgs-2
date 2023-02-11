From: "jbgosselin" <jbgosselin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gimme-aws-creds: init at 2.5.0
Date: Sat, 11 Feb 2023 12:56:11 +0000
Message-ID: <206598.rc1103622823@nixpkgs.nixlore.dev>
In-Reply-To: <206598.rc1102012601@nixpkgs.nixlore.dev>
References: <206598@nixpkgs.nixlore.dev> <206598.rc1102012601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206598#discussion_r1103622823
X-GitHub-Login: jbgosselin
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

Pushed replacing the global `with python.pkgs` with more narrow scoped ones when used.
