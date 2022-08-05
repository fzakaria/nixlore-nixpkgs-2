From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] nixosTest matrix (prev also modularity, option docs)
Date: Fri, 05 Aug 2022 11:36:51 +0000
Message-ID: <176557.rc938726799@nixpkgs.nixlore.dev>
In-Reply-To: <176557.rc934233456@nixpkgs.nixlore.dev>
References: <176557@nixpkgs.nixlore.dev> <176557.rc934233456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176557#discussion_r938726799
X-GitHub-Login: roberth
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

A correct understanding, but with some incorrect technicalities.
 - "declaration" should be "definition"
 - we're giving `runTest` a bit too much agency, but if we need to mention all indirections, we're not more helpful than the code itself. This applies also to my own writing as well.

I'm changing it to this
```suggestion
You may notice that the test appears to pull a `setup` value out of thin air.
Indeed this would fail if `runTest` had accessed `testScript` directly instead of looking inside the `matrix.<...>.module` options.
In those `matrix.<...>.module` contexts, the definition of `testScript` is valid.
Thanks to laziness, the invalid `testScript` is never accessed and never becomes a problem.
```
