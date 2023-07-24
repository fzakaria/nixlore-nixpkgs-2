From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Mon, 24 Jul 2023 21:00:02 +0000
Message-ID: <241558.rc1272750995@nixpkgs.nixlore.dev>
In-Reply-To: <241558.rc1271175196@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev> <241558.rc1271175196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#discussion_r1272750995
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gradio/default.nix b/pkgs/development/python-modules/gradio/default.nix
> @@ -0,0 +1,204 @@
> [...]
> +            if isinstance(exc, FileNotFoundError):
> +              tr.outcome, tr.wasxfail = 'skipped', "reason: Pypi dist bad."
> +        return tr
> +    '';
> +  in ''
> +    export HOME=$TMPDIR
> +    cat ${conftestSkipNetworkErrors} >> test/conftest.py
> +  '';

I don't trust the gradio devs, who tend to move fast and loose, to support this use case. My reason is that i did [this pr](https://github.com/gradio-app/gradio/pull/1706), to fix the missing test files on pypi. They they promptly broke it again within a few weeks.

I have bumped the version of the prior gradio pr about 3 times over the past year, and each time the list of tests to disable needed change. This proved quite time consuming  to maintain (hence that debug helper comment). Network and non-network tests are not grouped in any meaningful sense, so `disabledTestPaths` proved too aggressive while `disabledTests` proved too surgical and unmaintainable.

The conftest network xfail approach came upon me in a dream as an easily generalizable drop-in way to run as many tests as possible, without maintaining a `disabledTests` list, nor relying on upstream devs to support us poor distro maintainers. It is my brain child and I will defend it with passion :P.

To argue in favor of generalizing this xfail approach and a future check hook, here is a very coarse estimate of the number of packages which disable network tests, and likely a lot more, with `disableTestPaths`:

```shell
$ rg disabledTestPaths pkgs/development/python-modules/ -l | xargs rg network | wc -l
137
```

The conftest network xfail approach will for these likely improve testing coverage by a lot, and I believe such a hook will even remove a lot of `doChecks = false;` found in throughout our python package set.
