From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] paperless-ngx: init at 1.6.0, update NixOS service
Date: Mon, 11 Apr 2022 17:46:09 +0000
Message-ID: <168288.rc847587273@nixpkgs.nixlore.dev>
In-Reply-To: <168288.patch.0977227b8622@nixpkgs.nixlore.dev>
References: <168288@nixpkgs.nixlore.dev> <168288.patch.0977227b8622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168288#discussion_r847587273
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/paperless.nix b/nixos/tests/paperless.nix
> @@ -37,8 +35,11 @@ import ./make-test-python.nix ({ lib, ... }: {
> [...]
> -        assert "2005-10-16" in docs[0]['created']
> -        assert "2005-10-16" in docs[1]['created']
> +        assert "2005-10-16" in machine.succeed(
> +            "curl -u admin:admin -fs localhost:28981/api/documents/ | jq '.results | .[0] | .created'"
> +        )
> +        assert "2005-10-16" in machine.succeed(
> +            "curl -u admin:admin -fs localhost:28981/api/documents/ | jq '.results | .[1] | .created'"
> +        )

Ditto.
