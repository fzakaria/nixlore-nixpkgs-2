From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] activitywatch: init at 0.12.2
Date: Wed, 26 Apr 2023 21:08:21 +0000
Message-ID: <202935.rc1178400647@nixpkgs.nixlore.dev>
In-Reply-To: <202935.rc1178274500@nixpkgs.nixlore.dev>
References: <202935@nixpkgs.nixlore.dev> <202935.rc1178274500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202935#discussion_r1178400647
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aw-client/default.nix b/pkgs/development/python-modules/aw-client/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  nativeCheckInputs = [ pytest ];
> +  checkPhase = ''
> +    runHook preCheck
> +
> +    # Fake home folder for tests that write to $HOME
> +    export HOME="$TMP/fake-test-home"
> +    pytest tests/test_requestqueue.py

Should I still keep the `pythonImportsCheck = [ "aw_client" ];`?
