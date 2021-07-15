From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible, nixos/plausible: Default to listen on localhost.
Date: Thu, 15 Jul 2021 23:37:36 +0000
Message-ID: <130297.rc670870296@nixpkgs.nixlore.dev>
In-Reply-To: <130297.rc670850674@nixpkgs.nixlore.dev>
References: <130297@nixpkgs.nixlore.dev> <130297.rc670850674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130297#discussion_r670870296
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -195,6 +244,35 @@ in {
> [...]
> +                # Also works on IPv6.
> +                # Example: `127.0.0.1` -> `{127,0,0,1}`.
> +                erlangAddressTupleCommand = pkgs.writeTextFile {
> +                  executable = true;
> +                  name = "ip-to-erlang-address-tuple.exs";
> +                  text = ''
> +                    #! ${pkgs.elixir}/bin/elixir
> +                    {:ok, addr} = :inet.parse_address('${ip}')

> How about a case statement here?

Great point. I've force-pushed to print a better error message in that case.

> I am not sure the effect of the raise in elixir in a file, does it really return exit code 1?

`raise` does exit with code 1, but it also prints a stack trace. I've implemented an explicit stderr print now to print exactly what the user should see:

```
Invalid IP address 'garbage'; error: :einval
builder for '/nix/store/05317l8jk4iv7z0zxnvbsv1dgqk6hh6a-plausible-vm-args.drv' failed with exit code 1
```
