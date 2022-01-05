From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Wed, 05 Jan 2022 19:57:29 +0000
Message-ID: <140669.rc779099346@nixpkgs.nixlore.dev>
In-Reply-To: <140669.rc779069683@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.rc779069683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r779099346
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py b/pkgs/tools/virtualization/nixos-nspawn/nixos-nspawn.py
> @@ -0,0 +1,512 @@
> [...]
> +        trace_arg = None if not show_trace else "--show-trace"
> +        args = [
> +            "nix-env", "-p", f"{profile_dir}/system", "--arg", "config", nix_expr,
> +            "-f", eval_code, "--set", "--arg", "nixpkgs", "<nixpkgs>"
> +        ]
> +        if trace_arg is not None:
> +            args.append(trace_arg)
> +        run(args)

You would need to do something [like this](https://stackoverflow.com/questions/12270645/can-you-make-a-python-subprocess-output-stdout-and-stderr-as-usual-but-also-cap) in run. I took a look at the [NixOS test driver](https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/test-driver/test_driver/machine.py) and it actually suffers the same issue.

Another option would be to tee the command out to a temporary file, not capture stdout in Python, and then read that file after execution.
