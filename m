From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubo: 0.20.0 -> 0.21.0
Date: Tue, 25 Jul 2023 21:02:56 +0000
Message-ID: <241481.c1650556122@nixpkgs.nixlore.dev>
In-Reply-To: <241481@nixpkgs.nixlore.dev>
References: <241481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241481#issuecomment-1650556122
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mayeu can you add an assertion to the existing list of assertions instead? I think something like this should work:
```nix
{
  assertion = !((lib.versionAtLeast cfg.package.version "0.21") && (builtins.hasAttr "Experimental" cfg.settings) && (builtins.hasAttr "AcceleratedDHTClient" cfg.settings.Experimental));
  message = ''
    The `services.kubo.settings.Experimental.AcceleratedDHTClient` option was renamed to `services.kubo.settings.Routing.AcceleratedDHTClient` in Kubo 0.21.
  '';
}
```
I haven't tested this yet though.
