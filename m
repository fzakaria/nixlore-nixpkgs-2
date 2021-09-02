From: "fungalcofe" <fungalcofe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make epmd optionnal with Pleroma service
Date: Thu, 02 Sep 2021 12:41:40 +0000
Message-ID: <136405.c911635867@nixpkgs.nixlore.dev>
In-Reply-To: <136405@nixpkgs.nixlore.dev>
References: <136405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136405#issuecomment-911635867
X-GitHub-Login: fungalcofe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this is needed, to quote Erlang documentation:
"[-start_epmd true | false] This only applies if Erlang is started as a distributed node, i.e. if -name or -sname is specified. Otherwise, epmd is not started even if -start_epmd true is given."

From my understanding, while we don't provide the `--sname` or `--name` switches to Elixir, it won't start the `epmd` daemon.
I just tried this on my computer, without `--sname "lorem"` switch to `iex`, no ad-hoc `epmd` server is started (and an `epmd` service is started with the `--sname "lorem"` switch).

I alse tried a minimalist VM (nixos-rebuild build-vm) with `services.pleroma.epmd` option on and off, no `epmd` daemon/service is started when set to `false`.

VM's `configuration.nix` (from `pleroma-epmd` branch):
``` nix
{ ... }:

{
  services.pleroma = {
    enable = true;
    configs = [""];
    epmd = false;
  };

  networking.hostName = "test";
  users = {
    mutableUsers = false;
    users.root.password = "a";
  };
}
```
Command to build: `nixos-rebuild build-vm --fast -I nixos-config=./configuration.nix -I nixpkgs=.`
