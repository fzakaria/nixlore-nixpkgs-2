From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chia-dev-tools: init at 1.1.4
Date: Sun, 15 Jan 2023 17:32:37 +0000
Message-ID: <210765.rc1070650744@nixpkgs.nixlore.dev>
In-Reply-To: <210765.patch.23d63549dfbd@nixpkgs.nixlore.dev>
References: <210765@nixpkgs.nixlore.dev> <210765.patch.23d63549dfbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210765#discussion_r1070650744
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/chia-dev-tools/default.nix b/pkgs/applications/blockchains/chia-dev-tools/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  ];
> +
> +  checkInputs = with python3Packages; [
> +    pytestCheckHook
> +  ];
> +
> +  preCheck = "export HOME=$(mktemp -d)";
> +  postCheck = "unset HOME";

```suggestion
  preCheck = ''
    export HOME=$(mktemp -d)
  '';
```
we don't need to unset HOME
