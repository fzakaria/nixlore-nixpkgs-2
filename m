From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] json-schema-for-humans: init at 0.27.0
Date: Thu, 31 Dec 2020 19:27:25 +0000
Message-ID: <108071.rc550671649@nixpkgs.nixlore.dev>
In-Reply-To: <108071.patch.50ca640f4498@nixpkgs.nixlore.dev>
References: <108071@nixpkgs.nixlore.dev> <108071.patch.50ca640f4498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108071#discussion_r550671649
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/json-schema-for-humans/default.nix b/pkgs/development/python-modules/json-schema-for-humans/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    pygments pytz pyyaml requests
> +  ];
> +  preBuild = ''
> +      export PBR_VERSION=0.0.1
> +    '';
> +  checkInputs = [
> +    pytest beautifulsoup4
> +  ];

```suggestion
  nativeBuildInputs = [ pbr ];
  propagatedBuildInputs = [
    click dataclasses-json htmlmin jinja2 markdown2
    pygments pytz pyyaml requests
  ];

  preBuild = ''
      export PBR_VERSION=0.0.1
    '';

  checkInputs = [ pytest beautifulsoup4 ];
```
