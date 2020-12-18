From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.kivy: init at 2.0.0
Date: Fri, 18 Dec 2020 15:56:08 +0000
Message-ID: <104694.rc545926362@nixpkgs.nixlore.dev>
In-Reply-To: <104694.patch.4d27c0ebf7ae@nixpkgs.nixlore.dev>
References: <104694@nixpkgs.nixlore.dev> <104694.patch.4d27c0ebf7ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104694#discussion_r545926362
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kivy/default.nix b/pkgs/development/python-modules/kivy/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  /*
> +    We cannot run tests as Kivy tries to import itself before being fully
> +    installed.
> +    checkInputs = [ pytestCheckHook ];
> +    pytestFlagsArray = [ "kivy/tests" ];
> +  */
> +  doCheck = false;

You just need to avoid having "kivy" in the PWD. You could probably do the following to avoid local imports
```
preCheck  = ''
  cd kivy
'';
```
