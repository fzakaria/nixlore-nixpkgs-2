From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] OpenStack: init several clients
Date: Wed, 15 Sep 2021 12:49:10 +0000
Message-ID: <137838.rc709151892@nixpkgs.nixlore.dev>
In-Reply-To: <137838.patch.7e13a25c8e23@nixpkgs.nixlore.dev>
References: <137838@nixpkgs.nixlore.dev> <137838.patch.7e13a25c8e23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137838#discussion_r709151892
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tempest/default.nix b/pkgs/development/python-modules/tempest/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    # Tests expect these applications available as such.
> +    mkdir -p bin
> +    export PATH="$PWD/bin:$PATH"
> +    printf '#!${bash}/bin/bash\nexec ${python3.interpreter} -m tempest.cmd.main "$@"\n' > bin/tempest
> +    printf '#!${bash}/bin/bash\nexec ${python3.interpreter} -m tempest.cmd.subunit_describe_calls "$@"\n' > bin/subunit-describe-calls
> +    chmod +x bin/*
> +
> +    stestr --test-path tempest/tests run -e <(echo "\

```suggestion
    stestr --test-path tempest/tests run -e <(echo "
```
