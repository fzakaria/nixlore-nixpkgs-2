From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible, nixos/plausible: Default to listen on localhost.
Date: Thu, 15 Jul 2021 22:42:05 +0000
Message-ID: <130297.rc670850674@nixpkgs.nixlore.dev>
In-Reply-To: <130297.patch.1f99f696bdc0@nixpkgs.nixlore.dev>
References: <130297@nixpkgs.nixlore.dev> <130297.patch.1f99f696bdc0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130297#discussion_r670850674
X-GitHub-Login: happysalada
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

How about a case statement here? Just in case the parse ip fails.
probably something like
```
case :inet.parse_address('${ip}') do
  {:ok, addr} -> addr
  {:error, message} -> raise message
end
```

I am not sure the effect of the raise in elixir in a file, does it really return exit code 1? (just something that has to be tested)
