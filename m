From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Mon, 01 Aug 2022 07:48:16 +0000
Message-ID: <176557.rc934233456@nixpkgs.nixlore.dev>
In-Reply-To: <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.patch.ecd4e7316c54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r934233456
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.section.md b/nixos/doc/manual/development/writing-nixos-tests.section.md
> @@ -417,3 +478,183 @@ import ./make-test-python.nix
> [...]
> +```
> +
> +The example shows the solutions to the following problems:
> + - The test cases require different configuration. For example, the `smtp` test sets the backend to `"smtp"` for all nodes, instead of relying on the default value.
> + - One test case requires an extra VM. `nodes.smtpserver` is only defined for the `smtp` test.
> + - One test case needs extra setup to be done in the `testScript`. It uses an ad hoc module argument called `setup` to achieve this.
> +
> +You may notice that the test appears to pull a `setup` value out of thin air, and indeed this would fail if `runTest` had accessed `testScript` directly instead of looking inside the `matrix.<...>.module` options. Thanks to laziness, this is not a problem.

This does not explain at all why it works.
```suggestion
You may notice that the test appears to pull a `setup` value out of thin air.
Indeed, this would fail if `runTest` had accessed `testScript` directly instead of looking inside the `matrix.<...>.module` options.
Instead, `runTest` calls the top-level test module declaration in each of the configurations it produces, passing the `setup` argument with the value set in `_module.args.setup`.
```
Is this correct?
