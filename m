From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman: Add docker socket support
Date: Mon, 24 May 2021 10:32:02 +0000
Message-ID: <123841.rc637849164@nixpkgs.nixlore.dev>
In-Reply-To: <123841.patch.db31d8354d9c@nixpkgs.nixlore.dev>
References: <123841@nixpkgs.nixlore.dev> <123841.patch.db31d8354d9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123841#discussion_r637849164
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/podman.nix b/nixos/tests/podman.nix
> @@ -105,6 +118,26 @@ import ./make-test-python.nix (
> [...]
> +          podman.succeed("podman ps | grep sleeping")
> +          podman.succeed("docker stop sleeping")
> +          podman.succeed("docker rm sleeping")
> +
> +      with subtest("A podman non-member can not use the docker cli"):
> +          podman.fail(su_cmd("docker version", user="mallory"))
> +
> +      # TODO (roberth): add docker-compose or arion test (using docker-compose)

```suggestion
      # TODO: add docker-compose test
```

👍 for a `docker-compose` test but I'm not in favour adding an `arion` test to this file, like `ghostunnel` I think it should be tested separately.
