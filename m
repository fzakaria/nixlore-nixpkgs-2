From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] activitywatch: init at 0.12.2
Date: Wed, 26 Apr 2023 18:56:34 +0000
Message-ID: <202935.rc1178274185@nixpkgs.nixlore.dev>
In-Reply-To: <202935.patch.91f97cae903f@nixpkgs.nixlore.dev>
References: <202935@nixpkgs.nixlore.dev> <202935.patch.91f97cae903f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202935#discussion_r1178274185
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aw-core/default.nix b/pkgs/development/python-modules/aw-core/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ];
> +
> +  nativeCheckInputs = [ pytest ];
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    # Fake home folder for tests that write to $HOME
> +    export HOME="$TMP/fake-test-home"

```suggestion
    export HOME="$TMPDIR"
```
