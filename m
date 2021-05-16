From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] restore buildMix and its bootstrapper
Date: Sun, 16 May 2021 20:07:39 +0000
Message-ID: <122374.c841870479@nixpkgs.nixlore.dev>
In-Reply-To: <122374@nixpkgs.nixlore.dev>
References: <122374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122374#issuecomment-841870479
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Raphael Megzari ***@***.***> writes:

> @afontaine just to clarify a bit. The best way to test would be to use the
> tool https://github.com/ydlr/mix2nix to generate a deps.nix file. We are in
> the
> process of integrating this tool into nixpkgs. Since this tool will generate
> nix code including buildMix, this will be part of that process.

@happysalada I see! Okay so I have generated the following from
`mix2nix`:

`mix2nix` output
```nix
{ pkgs }:
with pkgs; with beamPackages;

rec {
	excoveralls = buildMix rec {
		name = "excoveralls";
		version = "0.11.1";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "0bxgsd397233mh7nkcqgw7zy3g7i636fvrr93hm04bfr5mdayga9";
		};

		beamDeps = [ hackney jason ];
	};

	plug_crypto = buildMix rec {
		name = "plug_crypto";
		version = "1.0.0";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "0nbphnzbfn2ffkdy219vkrlsxzgwdz6yij4mkdfznk211qpnihbk";
		};

		beamDeps = [];
	};

	murmur = buildMix rec {
		name = "murmur";
		version = "1.0.1";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "19lilrjw0s5634i7r7kyifxf6cdf0ccj9x5sw2psh52m385yh0qk";
		};

		beamDeps = [];
	};

	enquirer = buildMix rec {
		name = "enquirer";
		version = "0.1.0";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "1fs0j7230dzr30yx3mfgljda9xzn698c66yjn881y5wnml454i2r";
		};

		beamDeps = [];
	};

	tesla = buildMix rec {
		name = "tesla";
		version = "1.2.1";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "1jprxr98v8gfhdd8wrkx9zcmy1gac38iia5ryg8mx5c8g9xjgiyg";
		};

		beamDeps = [ hackney jason mime poison ];
	};

	certifi = buildRebar3 rec {
		name = "certifi";
		version = "2.4.2";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "0hxjiclbmadfd7pnaafwiqsnmp5nxqzr5gy8lavsfs85pbnpkm01";
		};

		beamDeps = [ parse_trans ];
	};

	plug = buildMix rec {
		name = "plug";
		version = "1.8.3";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "1l1l3fbs09y79sr37vhafy2qd71am0m4k1641vpbw69d73msljqn";
		};

		beamDeps = [ mime plug_crypto ];
	};

	fuzzyurl = buildMix rec {
		name = "fuzzyurl";
		version = "1.0.1";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "123rlb35hryqdgq8fgdsjy60p6vkh50c8r8d3s27hq4nxhm56yrk";
		};

		beamDeps = [];
	};

	dialyxir = buildMix rec {
		name = "dialyxir";
		version = "1.0.0-rc.6";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "0gvns9bc32y9bfbrfrqsf1ifmhwzbp26fpzx9xhs9hbv4rinsja9";
		};

		beamDeps = [ erlex ];
	};

	unicode_util_compat = buildRebar3 rec {
		name = "unicode_util_compat";
		version = "0.4.1";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "17a34ws9z12ms8avd7215v060n029vipbncf1srv1kc70k24h60x";
		};

		beamDeps = [];
	};

	jason = buildMix rec {
		name = "jason";
		version = "1.1.2";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "1zispkj3s923izkwkj2xvaxicd7m0vi2xnhnvvhkl82qm2y47y7x";
		};

		beamDeps = [];
	};

	phoenix_html = buildMix rec {
		name = "phoenix_html";
		version = "2.13.3";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "1nd7zfx6gsfg4lvmapvm00jns5lnay5r53alm8canccpsgbb60cb";
		};

		beamDeps = [ plug ];
	};

	mimerl = buildRebar3 rec {
		name = "mimerl";
		version = "1.0.2";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "0rd4gf45bhj5wwl2ksd925kwcc4zdk7jhkk2sxkjlwx22l8qwk3s";
		};

		beamDeps = [];
	};

	earmark = buildMix rec {
		name = "earmark";
		version = "1.3.5";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "01qd36ifkl8iif69czx0fqw4mkg23nm2hhlljzi43yqlsjgrjavn";
		};

		beamDeps = [];
	};

	erlex = buildMix rec {
		name = "erlex";
		version = "0.2.4";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "0ff4a8ydii2qsm0vhnw81s70ddaflfgjfgg9zk8g494grp3yn4ja";
		};

		beamDeps = [];
	};

	mint = buildMix rec {
		name = "mint";
		version = "1.2.0";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "1ar5a6srjhhxbp7mbl5d86jq350r4r5sjyrp6m5dzdwipsjv7jqr";
		};

		beamDeps = [ castore ];
	};

	parse_trans = buildRebar3 rec {
		name = "parse_trans";
		version = "3.3.0";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "0q5r871bzx1a8fa06yyxdi3xkkp7v5yqazzah03d6yl3vsmn7vqp";
		};

		beamDeps = [];
	};

	mox = buildMix rec {
		name = "mox";
		version = "0.5.1";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "055f6hkfz1h6gwv4g34vq3p3187fk0v9yy121ydc84936b7lc8q5";
		};

		beamDeps = [];
	};

	recase = buildMix rec {
		name = "recase";
		version = "0.6.0";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "1469g16zc4jmvng336572r1kmva804ixlsinwsr8w8ha88cf64l7";
		};

		beamDeps = [];
	};

	metrics = buildRebar3 rec {
		name = "metrics";
		version = "1.0.1";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "05lz15piphyhvvm3d1ldjyw0zsrvz50d2m5f2q3s8x2gvkfrmc39";
		};

		beamDeps = [];
	};

	idna = buildRebar3 rec {
		name = "idna";
		version = "6.0.0";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "1qinz59s5ndwbyf1p89i3w1a5mqqrfahd4k470kv062fnrg31pab";
		};

		beamDeps = [ unicode_util_compat ];
	};

	eliver = buildMix rec {
		name = "eliver";
		version = "2.0.3";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "11qyrr96yzkq4g89my6zz8si4ha6arb2jyz70jrz4l5q1gdk895x";
		};

		beamDeps = [ enquirer ];
	};

	phoenix_gon = buildMix rec {
		name = "phoenix_gon";
		version = "0.4.0";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "1mvz239sh6m3i680p7gim55b16pizm2ry5jy4vnfjyz0ycn4z891";
		};

		beamDeps = [ phoenix_html plug poison ];
	};

	hackney = buildRebar3 rec {
		name = "hackney";
		version = "1.14.3";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "01gplgxxqljx8mzda10jkm3sr3a1811yza6w8xbfk82a68glj5gd";
		};

		beamDeps = [ certifi idna metrics mimerl ssl_verify_fun ];
	};

	bunt = buildMix rec {
		name = "bunt";
		version = "0.2.0";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "0lw3v9kwbbcy1v6ygziiky887gffwwmxvyg4r1v0zm71kzhcgxbs";
		};

		beamDeps = [];
	};

	ssl_verify_fun = buildMix rec {
		name = "ssl_verify_fun";
		version = "1.1.4";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "13781naic6zvr9bhbqnn8s3kh38s1vig945qm4p4ybyn1zf62db0";
		};

		beamDeps = [];
	};

	ex_doc = buildMix rec {
		name = "ex_doc";
		version = "0.21.1";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "1pcx2pcnji1xm9nrm99zs27b1ym53qvpi0v20zssp21g9plzxllk";
		};

		beamDeps = [ earmark makeup_elixir ];
	};

	mojito = buildMix rec {
		name = "mojito";
		version = "0.7.6";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "1wk7d0h770dw1h4m78zyna2pnf507mm8wy4qmhcbzvibjx7zs0vs";
		};

		beamDeps = [ castore mint poolboy ];
	};

	makeup = buildMix rec {
		name = "makeup";
		version = "1.0.0";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "0v8q1j57335k1hybpcr8jkrwrhphd6bnja9icqcn0hfa5jv6w351";
		};

		beamDeps = [ nimble_parsec ];
	};

	credo = buildMix rec {
		name = "credo";
		version = "1.0.4";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "03rkkjvggwwwn30xidjdnv1iqqlw72fyginxn2m1rc1vwqpssxsn";
		};

		beamDeps = [ bunt jason ];
	};

	inch_ex = buildMix rec {
		name = "inch_ex";
		version = "2.0.0";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "1a4rjcy3hn5pc40si1d1y7qg0b0mnxx6pw825la67ky8r9gfrl4n";
		};

		beamDeps = [ bunt jason ];
	};

	poison = buildMix rec {
		name = "poison";
		version = "3.1.0";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "1kng8xadrs03i77irxvdk9vfncrqzncmgxc5gc8y8gkknw76dj7y";
		};

		beamDeps = [];
	};

	mime = buildMix rec {
		name = "mime";
		version = "1.3.1";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "1wbmp3rsdac4yznahr76712vdkjb41ilrgri14da798cd8fpdgkc";
		};

		beamDeps = [];
	};

	junit_formatter = buildMix rec {
		name = "junit_formatter";
		version = "3.0.1";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "1yaacqh0792g8ncvrn74zirlf6c42cdlzi57djxnh98dki2qzfjm";
		};

		beamDeps = [];
	};

	castore = buildMix rec {
		name = "castore";
		version = "0.1.8";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "0v5v8b9b36w4hy5s9jbx4jr8r04z62401p4sd2y5gc5dp82q7ar3";
		};

		beamDeps = [];
	};

	stream_data = buildMix rec {
		name = "stream_data";
		version = "0.4.3";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "16m1ycxzr4c1fxl4bbm7cyiprdrj2rji9m7wfizqkg7h06ldbbvx";
		};

		beamDeps = [];
	};

	poolboy = buildRebar3 rec {
		name = "poolboy";
		version = "1.5.2";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "1qq116314418jp4skxg8c6jx29fwp688a738lgaz6h2lrq29gmys";
		};

		beamDeps = [];
	};

	nimble_parsec = buildMix rec {
		name = "nimble_parsec";
		version = "0.5.1";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "13ys63h7bp15z7jr07537vbi18xzykl4j39jaxls7cqzhbffpqq0";
		};

		beamDeps = [];
	};

	makeup_elixir = buildMix rec {
		name = "makeup_elixir";
		version = "0.14.0";

		src = fetchHex {
			pkg = "${name}";
			version = "${version}";
			sha256 = "1zwybr85wz0k0naj5p4ns5x2alz96w7fkinp5ymbp19a4b3idcyl";
		};

		beamDeps = [ makeup ];
	};

}
```
and now I have a `flake.nix` that looks like:
```nix
{
  description = "A feature flags client for elixir";
  inputs.nixpkgs.url = "github:ydlr/nixpkgs/restore_buildMix";
  inputs.flake-utils.url = "github:numtide/flake-utils";

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        erlangR23 = pkgs.beam.packages.erlangR23;
        erlang = erlangR23.erlang;
        elixir = erlangR23.elixir_1_10;
        beamDeps = import ./mix.nix { inherit pkgs; };
      in {
        devShell = self.packages.${system}.unleash.env;
        packages.unleash = erlangR23.buildMix {
          name = "unleash";
          version = "1.7.2";
          src = ./.;
          beamDeps = with beamDeps; [
            recase
            mojito
            murmur
            jason
            plug
            phoenix_gon
          ];
        };
      });
}
```
`nix build .#unleash` works great! (It does complain about a missing
`prod.exs`, but that's more my fault than anything 😅)

I do have a couple questions though...

1. Can `mix2nix` maybe provide some quick collections of the
   `dev`/`test`/`prod` dependencies? I could see the `beamDeps` list
   getting out of hand quickly on larger projects, although I understand
   it is probably a bit of a challenge 🤔
2. How can I use `<package>.env` as my `devShell` and build/run/test all
   the things? `mix` is missing, and so is `genericBuild`.

Either way, great work @ydlr 👍 It works great on my simple lib

[Link to the lib] (without the above) for the curious.

[Link to the lib]: https://gitlab.com/afontaine/unleash_ex

PS: today I learnt GitHub does not parse email replies as markdown... bummer :slightly_smiling_face:
