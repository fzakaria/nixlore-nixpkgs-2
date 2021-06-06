From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] python3Packages.google-cloud-*: updates
Date: Sun, 06 Jun 2021 23:37:23 +0000
Message-ID: <126015.rc646203486@nixpkgs.nixlore.dev>
In-Reply-To: <126015.patch.07ad761bfc6a@nixpkgs.nixlore.dev>
References: <126015@nixpkgs.nixlore.dev> <126015.patch.07ad761bfc6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126015#discussion_r646203486
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-cloud-bigtable/default.nix b/pkgs/development/python-modules/google-cloud-bigtable/default.nix
> @@ -1,33 +1,55 @@
> [...]
> +  checkInputs = [
> +    mock
> +    pytestCheckHook
> +  ];
>  
>    checkPhase = ''
> +    # Prevent google directory from shadowing google imports
>      rm -r google

getting a lot of these failures:

```
  Executing pytestCheckPhase
  rm: cannot remove 'google': No such file or directory
```
