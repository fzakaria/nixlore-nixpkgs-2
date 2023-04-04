From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Tue, 04 Apr 2023 17:32:24 +0000
Message-ID: <223664.rc1157564954@nixpkgs.nixlore.dev>
In-Reply-To: <223664.rc1157526091@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev> <223664.rc1157526091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#discussion_r1157564954
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-imports-check-libstdcxx/test_forward_compatibility_fails.py b/pkgs/development/python-modules/python-imports-check-libstdcxx/test_forward_compatibility_fails.py
> @@ -0,0 +1,39 @@
> [...]
> +)
> +
> +print(
> +    "The python interpreter has correctly loaded the old version of"
> +    f" libstdc++ as expected: {loaded_libraries}",
> +    file=sys.stderr,
> +)
> +sys.exit(1)

The state strikes back again. Yup, definitely refactoring this.

Here's an explanation before I myself have forgot it.

On line 18 we have already printed the error message that the test appears to be infallible (=useless).

Then, the reason we expected to see an `ImportError` is because we have forced python to load the old libstdc++ in the beginning of the program, and then tried to import `load_libstdcxx_new` that couldn't look up the symbols it needed.

Now what does it mean if we have reached this last print? It means that our tricks worked, and we have indeed loaded the old libstdc++ first, but our `load_libstdcxx_new` didn't require any new symbols.

This is different from the errors the asserts above signal
