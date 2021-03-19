From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpt2tc: init at 2020-12-30
Date: Fri, 19 Mar 2021 21:49:44 +0000
Message-ID: <116287.rc597992332@nixpkgs.nixlore.dev>
In-Reply-To: <116287.patch.fab960816311@nixpkgs.nixlore.dev>
References: <116287@nixpkgs.nixlore.dev> <116287.patch.fab960816311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116287#discussion_r597992332
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gpt2tc/default.nix b/pkgs/tools/text/gpt2tc/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    ./0002-fix-download-url.patch
> +  ];
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  buildInputs = [
> +    (python3.withPackages (p: with p; [ numpy tensorflow ]))
> +  ];

if this is needed at runtime, you should use a `wrapProgram` passing it on the PATH before executing the program.

Otherwise this python environment will only be present during the build.
