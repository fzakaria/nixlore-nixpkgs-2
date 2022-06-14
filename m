From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hpccm: init at 22.5.0
Date: Tue, 14 Jun 2022 23:23:50 +0000
Message-ID: <177669.rc897397103@nixpkgs.nixlore.dev>
In-Reply-To: <177669@nixpkgs.nixlore.dev>
References: <177669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177669#discussion_r897397103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/hpccm/default.nix b/pkgs/applications/virtualization/hpccm/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "sha256-zR5+X9BKaUvLPQ05FnfU817esgxVqP8n+wfdWy20BN4=";
> +  };
> +
> +  propagatedBuildInputs = [ six archspec ];
> +  checkInputs = [ pytestCheckHook pytest-xdist ];
> +
> +  # These two tests require git
> +  disabledTests = [ "test_commit" "test_tag" ];

```suggestion
  disabledTests = [
    # tests require git
    "test_commit"
    "test_tag"
  ];
```
