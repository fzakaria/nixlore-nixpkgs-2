From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.withings-api: init at 2.4.0
Date: Sun, 16 Oct 2022 19:19:39 +0000
Message-ID: <196312.rc996483227@nixpkgs.nixlore.dev>
In-Reply-To: <196312.patch.d40e8fe85ca1@nixpkgs.nixlore.dev>
References: <196312@nixpkgs.nixlore.dev> <196312.patch.d40e8fe85ca1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196312#discussion_r996483227
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/withings-api/default.nix b/pkgs/development/python-modules/withings-api/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    poetry
> +    arrow
> +    requests-oauth
> +    requests-oauthlib
> +    typing-extensions
> +    pydantic
> +  ];
> +

```suggestion

  checkInputs = [
    unittestCheckHook
  ];
```

Please configure an explicit test hook. We really want to run upstream tests to make sure our packaging isn't broken.
