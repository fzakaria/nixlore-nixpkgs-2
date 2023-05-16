From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Add opentelemetry packages to python3Packages
Date: Tue, 16 May 2023 12:11:59 +0000
Message-ID: <227333.rc1195070176@nixpkgs.nixlore.dev>
In-Reply-To: <227333.patch.b86f1130de16@nixpkgs.nixlore.dev>
References: <227333@nixpkgs.nixlore.dev> <227333.patch.b86f1130de16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227333#discussion_r1195070176
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/opentelemetry-semantic-conventions/default.nix b/pkgs/development/python-modules/opentelemetry-semantic-conventions/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  src = fetchFromGitHub
> +    {
> +      owner = "open-telemetry";
> +      repo = "opentelemetry-python";
> +      rev = "refs/tags/v${version}";
> +      sha256 = "sha256-ZUdYDnVvGKyZ+7oQ7b9tJcoX+gUi/wPHBDLwZOKidgQ=";
> +      sparseCheckout = [ "/${pname}" ];
> +    } + "/${pname}";

```suggestion
  src = fetchFromGitHub {
    owner = "open-telemetry";
    repo = "opentelemetry-python";
    rev = "refs/tags/v${version}";
    hash = "sha256-ZUdYDnVvGKyZ+7oQ7b9tJcoX+gUi/wPHBDLwZOKidgQ=";
    sparseCheckout = [ "/${pname}" ];
  } + "/${pname}";
```
