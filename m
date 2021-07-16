From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible, nixos/plausible: Default to listen on localhost.
Date: Fri, 16 Jul 2021 00:29:39 +0000
Message-ID: <130297.rc670886594@nixpkgs.nixlore.dev>
In-Reply-To: <130297.rc670848471@nixpkgs.nixlore.dev>
References: <130297@nixpkgs.nixlore.dev> <130297.rc670848471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130297#discussion_r670886594
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/plausible.nix b/nixos/modules/services/web-apps/plausible.nix
> @@ -195,6 +244,35 @@ in {
> [...]
> +                # Example: `127.0.0.1` -> `{127,0,0,1}`.
> +                erlangAddressTupleCommand = pkgs.writeTextFile {
> +                  executable = true;
> +                  name = "ip-to-erlang-address-tuple.exs";
> +                  text = ''
> +                    #! ${pkgs.elixir}/bin/elixir
> +                    {:ok, addr} = :inet.parse_address('${ip}')
> +                    IO.puts(inspect(addr))

I've made that clearer with a comment.
