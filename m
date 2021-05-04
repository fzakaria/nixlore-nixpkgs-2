From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mix2nix: init at 0.1.2
Date: Tue, 04 May 2021 06:35:47 +0000
Message-ID: <121555.c831714416@nixpkgs.nixlore.dev>
In-Reply-To: <121555@nixpkgs.nixlore.dev>
References: <121555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121555#issuecomment-831714416
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By just copying and pasting the old files, I get this error on building my project
```
error: builder for '/nix/store/43cr5fv0gl725jxh56pv5n0rli0wxcyn-cowboy_telemetry-0.3.1.drv' failed with exit code 1;
       last 10 log lines:
       > ===> Compiling hex_core
       > ===> Compiling rebar3_hex
       > ===> Verifying dependencies...
       > ===> Upgrading telemetry v0.4.2
       > ===> Analyzing applications...
       > ===> Compiling telemetry
       > ===> Compiling ranch
       > ===> Compiling _build/default/lib/ranch/src/ranch_protocol.erl failed
       > _build/default/lib/ranch/ebin/ranch_protocol.bea#:none: error writing file: permission denied
       >
       For full logs, run 'nix log /nix/store/43cr5fv0gl725jxh56pv5n0rli0wxcyn-cowboy_telemetry-0.3.1.drv'.
error: 1 dependencies of derivation '/nix/store/fqz5211s0phjki38nngngl747d3kcycj-union-0.0.1.drv' failed to build
```

I'm going to do some more testing to try to figure out how a potentially new `buildMix` should work. Perhaps we can call it `buildMixDep`? I'll update with anything I find out.
