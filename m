From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] init nimbo at 0.2.4
Date: Sat, 08 May 2021 19:13:43 +0000
Message-ID: <121633.rc628785847@nixpkgs.nixlore.dev>
In-Reply-To: <121633.patch.657292b5a440@nixpkgs.nixlore.dev>
References: <121633@nixpkgs.nixlore.dev> <121633.patch.657292b5a440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121633#discussion_r628785847
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/nimbo/default.nix b/pkgs/applications/misc/nimbo/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "nimbo-sh";
> +    repo = pname;
> +    sha256 = "1fs28s9ynfxrb4rzba6cmik0kl0q0vkpb4zdappsq62jqf960k24";
> +    rev = "v${version}";
> +  };
> +
> +  propagatedBuildInputs =
> +    [ setuptools boto3 awscli requests click pyyaml pydantic ];

```suggestion
, pythonOlder, fetchFromGitHub, awscli }:

buildPythonApplication rec {
  pname = "nimbo";
  version = "0.2.4";
  disabled = pythonOlder "3.6";

  src = fetchFromGitHub {
    owner = "nimbo-sh";
    repo = pname;
    rev = "v${version}";
    sha256 = "1fs28s9ynfxrb4rzba6cmik0kl0q0vkpb4zdappsq62jqf960k24";
  };

  propagatedBuildInputs = [ setuptools boto3 awscli requests click pyyaml pydantic ];
```
