From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: handle packages with extra requirements
Date: Tue, 12 Apr 2022 02:05:52 +0000
Message-ID: <167630.rc847877644@nixpkgs.nixlore.dev>
In-Reply-To: <167630.rc847796163@nixpkgs.nixlore.dev>
References: <167630@nixpkgs.nixlore.dev> <167630.rc847796163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167630#discussion_r847877644
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pure-python-adb/default.nix b/pkgs/development/python-modules/pure-python-adb/default.nix
> @@ -11,11 +17,23 @@ buildPythonPackage rec {
> [...]
> +    pytestCheckHook
> +  ]
> +  ++ passthru.extras-require.async;
> +
> +  pythonImportsCheck = lib.optionals doCheck [
> +    "ppadb.client"
> +    "ppadb.client_async"
> +  ];

Again … good catch! Thank you.
