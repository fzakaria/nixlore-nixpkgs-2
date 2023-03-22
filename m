From: "benxiao" <benxiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.thinc: fix build
Date: Wed, 22 Mar 2023 22:05:26 +0000
Message-ID: <222275.rc1145456045@nixpkgs.nixlore.dev>
In-Reply-To: <222275.rc1144896623@nixpkgs.nixlore.dev>
References: <222275@nixpkgs.nixlore.dev> <222275.rc1144896623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222275#discussion_r1145456045
X-GitHub-Login: benxiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/thinc/default.nix b/pkgs/development/python-modules/thinc/default.nix
> @@ -71,6 +71,10 @@ buildPythonPackage rec {
>      pytestCheckHook
>    ];
> 
> +  postPatch = ''
> +    substituteInPlace setup.cfg --replace "blis>=0.7.8,<0.8.0" "blis"

@bcdarwin I tried that. but it doesn't seem to affect setup.cfg. I was looking at the pythoinRelexDepsHook shell script, but its still a mystery what files they will act on. by the way. really appreciate that you review my MRs. thanks.
