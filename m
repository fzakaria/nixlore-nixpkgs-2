From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] xxh: init at 0.8.8
Date: Wed, 22 Dec 2021 05:35:58 +0000
Message-ID: <147189.rc773611685@nixpkgs.nixlore.dev>
In-Reply-To: <147189.rc756463695@nixpkgs.nixlore.dev>
References: <147189@nixpkgs.nixlore.dev> <147189.rc756463695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147189#discussion_r773611685
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/xxh/default.nix b/pkgs/tools/networking/xxh/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  version = "0.8.7";
> +  src = fetchFromGitHub {
> +    owner = pname;
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-AKfiFBaV8DC/Z7Bc+ZpwcJor/mzYomUaQKKobKXICn4=";
> +  };
> +  propagatedBuildInputs = [ pexpect pyyaml openssh ];

We should be able to do 

```
pythonImportsCheck = [ "xxh" ];
```
or 
```
pythonImportsCheck = [ "xxh.xxh" ];
```
