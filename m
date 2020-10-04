From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{irctokens,ircstates,ircrobots}: init
Date: Sun, 04 Oct 2020 16:30:54 +0000
Message-ID: <99521.rc499264225@nixpkgs.nixlore.dev>
In-Reply-To: <99521.patch.c70681f33429@nixpkgs.nixlore.dev>
References: <99521@nixpkgs.nixlore.dev> <99521.patch.c70681f33429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99521#discussion_r499264225
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/async_stagger/default.nix b/pkgs/development/python-modules/async_stagger/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  checkInputs = [
> +    pytestCheckHook
> +    pytest-asyncio
> +    pytest-mock
> +  ];
> +
> +  disabledTests = lib.optional (!pythonOlder "3.8") [

this is of shape `[[string]]`
```suggestion
  disabledTests = lib.optionals (!pythonOlder "3.8") [
```
