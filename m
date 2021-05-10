From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mix2nix: init at 0.1.2
Date: Mon, 10 May 2021 03:58:37 +0000
Message-ID: <121555.c836135515@nixpkgs.nixlore.dev>
In-Reply-To: <121555@nixpkgs.nixlore.dev>
References: <121555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121555#issuecomment-836135515
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I think I have a fix for the problem.
I made a PR here to show also a couple of additional changes that I think should be made
https://github.com/NixOS/nixpkgs/pull/122415

I wrote about the gist of the fix there, but here is a brief description.
The rebar3-bootstrap script will symlink the dependencies to  `_build/default/lib`. However even if the dependencies are there and compiled, it will still try to compile it's dependencies. It seems that the `_checkouts` directory should be used instead to symlink dependencies
https://rebar3.readme.io/docs/dependencies#checkout-dependencies
@dlesl sorry to bring you into this, but perhaps you have an opinion on this? If you don't have time or don't have an opinion, no worries at all. since the failure happens with `buildRebar3` I thought you might have relevant knowledge.

I think the last step is to symlink dependencies in `mix-release` and it should be good. (if you would rather do this in a separate PR, no worries at all).

One more thing that we might want to have a look at is the way phases are defined inside `build-mix`
the
```
    configurePhase =
      if configurePhase == null
      then ''
        runHook preConfigure
        ${erlang}/bin/escript ${bootstrapper}
        runHook postConfigure
      ''
      else configurePhase;
```
is not very idiomatic no?
should it not be something like
```
   configurePhase = attrs.configurePhase or ''
      runHook preConfigure
        ${erlang}/bin/escript ${bootstrapper}
        runHook postConfigure
      '';
```

Let me know if anything.
