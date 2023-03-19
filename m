From: "Alizter" <Alizter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lwd: init at 0.3
Date: Sun, 19 Mar 2023 16:23:42 +0000
Message-ID: <221929.rc1141405520@nixpkgs.nixlore.dev>
In-Reply-To: <221929.rc1141330494@nixpkgs.nixlore.dev>
References: <221929@nixpkgs.nixlore.dev> <221929.rc1141330494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221929#discussion_r1141405520
X-GitHub-Login: Alizter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lwd/default.nix b/pkgs/development/ocaml-modules/lwd/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  duneVersion = "3";
> +
> +  src = fetchurl {
> +    url = "https://github.com/let-def/lwd/releases/download/v${version}/lwd-${version}.tbz";
> +    sha256 = "sha256-H/vyW2tn2OBuWwcmPs8NcINXgFe93MSxRd8dzeoXARI=";
> +  };
> +
> +  buildInputs = [ seq ];

When I do the change you suggest here, I get this:
```
nix-repl> :b ocamlPackages.lwd
error: builder for '/nix/store/vc1aj7f7i5m0q5zkxhcp3apb101h8lqz-ocaml4.14.1-lwd-0.3.drv' failed with exit code 1;
       last 10 log lines:
       > File "lib/lwd/dune", line 5, characters 13-16:
       > 5 |   (libraries seq)
       >                  ^^^
       > Error: Library "seq" not found.
       > -> required by library "lwd" in _build/default/lib/lwd
       > -> required by _build/default/META.lwd
       > -> required by _build/install/default/lib/lwd/META
       > -> required by _build/default/lwd.install
       > -> required by alias install
       >
       For full logs, run 'nix log /nix/store/vc1aj7f7i5m0q5zkxhcp3apb101h8lqz-ocaml4.14.1-lwd-0.3.drv'.

```
