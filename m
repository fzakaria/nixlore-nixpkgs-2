From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault: Support secure config file
Date: Mon, 27 Sep 2021 12:00:53 +0000
Message-ID: <107323.c927803571@nixpkgs.nixlore.dev>
In-Reply-To: <107323@nixpkgs.nixlore.dev>
References: <107323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107323#issuecomment-927803571
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @roberth :wave:

Your ideas here ended up being a bit of a pattern for me in a few nixops networks I have:
```nix
services.foo.settings = {
  # blah blah
};
deployments.keys."foo.conf" = {
  text = generators.toKeyValue { } cfg.settings;
  user = "foo";
  group = "foo";
  destDir = stateDir;
};
```

Secrets management can be a real hassle in NixOS. Not that I have thought it out too much, but I don't see any real problems if we were to add some sort of mechanism like `deployments` to NixOS itself - something that could write files out without touching the nix store.

Do you have any thoughts on that? Good idea? Bad idea? Impractical?

Any feedback appreciated. Thanks!
