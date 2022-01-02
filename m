From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minigalaxy: init at 1.1.0
Date: Sun, 02 Jan 2022 15:43:50 +0000
Message-ID: <151136.rc777225619@nixpkgs.nixlore.dev>
In-Reply-To: <151136.patch.74ae0ea8b794@nixpkgs.nixlore.dev>
References: <151136@nixpkgs.nixlore.dev> <151136.patch.74ae0ea8b794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151136#discussion_r777225619
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/minigalaxy/default.nix b/pkgs/applications/misc/minigalaxy/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    sha256 = "sha256-BbtwLuG5TH/+06Ez8+mwSAjG1IWg9/3uxzjmgPHczAw=";
> +  };
> +
> +  # Prevent homeless error
> +  preCheck = "export HOME=$PWD";
> +
> +  checkPhase = ''
> +    env HOME=$PWD LC_ALL=en_US.UTF-8 pytest

```suggestion
    runHook preCheck
    env HOME=$PWD LC_ALL=en_US.UTF-8 pytest
    runHook postCheck
```
