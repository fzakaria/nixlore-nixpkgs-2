From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli2: fix completion
Date: Fri, 13 Nov 2020 20:01:24 +0000
Message-ID: <103718.rc523193242@nixpkgs.nixlore.dev>
In-Reply-To: <103718.rc523192975@nixpkgs.nixlore.dev>
References: <103718@nixpkgs.nixlore.dev> <103718.rc523192975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103718#discussion_r523193242
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/awscli2/default.nix b/pkgs/tools/admin/awscli2/default.nix
> @@ -67,6 +67,8 @@ with py.pkgs; buildPythonApplication rec {
>    ];
>  
>    postInstall = ''
> +    mkdir -p $out/autocomplete/data
> +    python3 scripts/gen-ac-index --index-location $out/autocomplete/data/ac.index

Regarding completions, see also a7cb88c3def629f4d950d819254c27c1b328b2ac. Maybe relevant.
