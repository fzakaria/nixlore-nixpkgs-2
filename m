From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add python-engineio_3 and python-socketio_4
Date: Tue, 16 Feb 2021 01:15:30 +0000
Message-ID: <113247.rc576493165@nixpkgs.nixlore.dev>
In-Reply-To: <113247.patch.32f67cd3e499@nixpkgs.nixlore.dev>
References: <113247@nixpkgs.nixlore.dev> <113247.patch.32f67cd3e499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113247#discussion_r576493165
X-GitHub-Login: graham33
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-socketio/4.nix b/pkgs/development/python-modules/python-socketio/4.nix
> @@ -0,0 +1,47 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "socketio" ];
> +
> +  # pytestCheckHook seems to change the default log level to WARNING, but the
> +  # tests assert it is ERROR
> +  disabledTests = [ "test_logger" ];

I couldn't see what was causing this (if I just use `pytest` rather than `pytestCheckHook` the tests pass), but it was easy enough to disable these tests.
