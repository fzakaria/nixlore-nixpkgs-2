From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacup: init at 1.1.0
Date: Thu, 11 May 2023 09:44:50 +0000
Message-ID: <224420.rc1190915956@nixpkgs.nixlore.dev>
In-Reply-To: <224420.patch.9ea4232765c7@nixpkgs.nixlore.dev>
References: <224420@nixpkgs.nixlore.dev> <224420.patch.9ea4232765c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224420#discussion_r1190915956
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/pacup/default.nix b/pkgs/tools/package-management/pacup/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "pacstall";
> +    repo = name;
> +    rev = version;
> +    hash = "sha256-Hl/Gq/cZz4RGYKTuyDlrhATAUYEzKEuYIm0JdToN/ZY=";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [ poetry-core httpx rich typer packaging ];

```suggestion
  nativeBuildInputs = with python3Packages; [ poetry-core ];

  propagatedBuildInputs = with python3Packages; [ httpx rich typer packaging ];
```
