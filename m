From: "smaximov" <smaximov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elixir LS is being built with incorrect OTP version when overriding elixir input
Date: Thu, 29 Jul 2021 10:16:06 +0000
Message-ID: <131815.c888992579@nixpkgs.nixlore.dev>
In-Reply-To: <131815@nixpkgs.nixlore.dev>
References: <131815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131815#issuecomment-888992579
X-GitHub-Login: smaximov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The fix would be to have those function get passed elixir as an argument.

Do you suggest moving `elixir` from the package input to the function input attribute? e.g.

```diff
-{ stdenvNoCC, lib, elixir, hex, rebar, rebar3, cacert, git }:
+{ stdenvNoCC, lib, hex, rebar, rebar3, cacert, git }:
 
 { pname
 , version
 , sha256
 , src
+, elixir
 , mixEnv ? "prod"
 , debug ? false
 , meta ? { }
```

BTW, if we're overriding the Elixir package, shouldn't we override `hex` as well?

> The problem is that those functions are used by other packages as well, so the change might involve something like 5 packages.

And what if we did something like this?

```nix
{ stdenvNoCC, lib, elixir, hex, rebar, rebar3, cacert, git }:

let
  elixir-package = elixir;
in
{ pname
, version
, sha256
, src
, elixir ? elixir-package
, mixEnv ? "prod"
, debug ? false
, meta ? { }
, patches ? []
, ...
}@attrs:
stdenvNoCC.mkDerivation (attrs // {
  # ...
})
```

This way these 5 packages will continue to use the latest Elixir by default, but we'll be able to override the Elixir version where it matters.

> If you can do with the workaround for now, it would be the best

I probably can, I don't even know if using Elixir LS with a different Elixir version than the Elixir version it was compiled with can cause any issue (it just seems wrong to me).
