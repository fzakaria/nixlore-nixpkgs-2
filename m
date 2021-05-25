From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Conduit
Date: Tue, 25 May 2021 23:17:39 +0000
Message-ID: <124435.rc639269842@nixpkgs.nixlore.dev>
In-Reply-To: <124435@nixpkgs.nixlore.dev>
References: <124435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124435#discussion_r639269842
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/conduit.nix b/nixos/tests/conduit.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  testScript = ''
> +    start_all()
> +    serverconduit.wait_for_unit("conduit.service")
> +    serverconduit.wait_until_succeeds(
> +        "curl --fail http://127.0.0.1:6167/_matrix/client/r0/login"
> +    )
> +    serverconduit.succeed("[ -e /var/lib/conduit/conduit.db ]")

```suggestion
    serverconduit.wait_for_file("/var/lib/conduit/conduit.db")
```
