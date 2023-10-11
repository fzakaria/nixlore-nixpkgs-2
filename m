From: "alexpearce" <alexpearce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Beam modules throw `bus error` in aarch64-darwin on macOS 14 Sonoma
Date: Wed, 11 Oct 2023 11:18:46 +0000
Message-ID: <258100.c1757459374@nixpkgs.nixlore.dev>
In-Reply-To: <258100@nixpkgs.nixlore.dev>
References: <258100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258100#issuecomment-1757459374
X-GitHub-Login: alexpearce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> workaround for now is disabling jit on the erlang building!

For those wondering what that might look like:

```nix
# Choose your Erlang version here, e.g. R25 or R26.
erlang = pkgs.beam.interpreters.erlangR25.override {
  configureFlags = ["--disable-jit"];
};
# Access BEAM packages via beamPackages,
# e.g. `beamPackages.elixir` or `beamPackages.elixir-ls`.
beamPackages = beam.packagesWith erlang;
```
