From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh-history-to-fish: init at 0.3.0
Date: Wed, 09 Aug 2023 14:03:59 +0000
Message-ID: <248086.rc1288537919@nixpkgs.nixlore.dev>
In-Reply-To: <248086.patch.4ebf6f397dc4@nixpkgs.nixlore.dev>
References: <248086@nixpkgs.nixlore.dev> <248086.patch.4ebf6f397dc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248086#discussion_r1288537919
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zsh-history-to-fish/default.nix b/pkgs/tools/misc/zsh-history-to-fish/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-expPuffZttyXNRreplPC5Ee/jfWAyOnmjTIMXONtrnw=";
> +  };
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    click
> +  ];

```suggestion
  ];
  
  # upstream has no tests
  doCheck = false;
  
  pythonImportsCheck = [
    "zsh_history_to_fish"
  ];
```
Would you please add `doCheck = false` and `pythonImportsCheck` since there are no tests?
pythonImportsCheck is useful for python application/package to simply check behavior.
