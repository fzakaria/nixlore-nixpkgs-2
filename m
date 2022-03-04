From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python updates 2022-03-02
Date: Fri, 04 Mar 2022 13:19:52 +0000
Message-ID: <162538.rc819563035@nixpkgs.nixlore.dev>
In-Reply-To: <162538.rc819479324@nixpkgs.nixlore.dev>
References: <162538@nixpkgs.nixlore.dev> <162538.rc819479324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162538#discussion_r819563035
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/trio/default.nix b/pkgs/development/python-modules/trio/default.nix
> @@ -13,19 +13,45 @@
> [...]
> +    jedi
> +    pyopenssl
> +    pytestCheckHook
> +    trustme
> +    yapf
> +  ];
> +
> +  preCheck = ''

That all code patching is done in patches or postPatch and this isn't changing after building, installing or checking. Doing patching in multiple places is getting really messy the more things are changed especially when it is done in multiple phases.
