From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jc: 1.14.0 -> 1.14.1
Date: Sat, 09 Jan 2021 13:37:27 +0000
Message-ID: <108856.rc554428335@nixpkgs.nixlore.dev>
In-Reply-To: <108856.patch.a87576371f8c@nixpkgs.nixlore.dev>
References: <108856@nixpkgs.nixlore.dev> <108856.patch.a87576371f8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108856#discussion_r554428335
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jc/default.nix b/pkgs/development/python-modules/jc/default.nix
> @@ -5,22 +5,25 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "0js3mqp6xxg45qsz8wnyyqf4m0wj1kz67bkmvirhdy7s01zhd5hq";
> +    sha256 = "1vzzz7dlg6apxhcl0qkfdpp2v9d0q6jyafpfmklkcbjs31zvwcsw";
>    };
>  
>    propagatedBuildInputs = [ ruamel_yaml xmltodict pygments ];
>  
> +  checkInputs = [ pytestCheckHook ];

Now running tests with pytestCheckHook because jc generates wrong unix
timestamps in test_last_F_ubuntu_20_4 test_last_wF_centos_7_7 otherwise.
