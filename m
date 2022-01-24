From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PipeWire status tracking issue
Date: Mon, 24 Jan 2022 16:28:11 +0000
Message-ID: <102547.c1020286553@nixpkgs.nixlore.dev>
In-Reply-To: <102547@nixpkgs.nixlore.dev>
References: <102547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102547#issuecomment-1020286553
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so I ended up with this wonderful piece of config to enable the echo cancellation module:
```
    config.pipewire = let
      defaultConf = lib.importJSON "${nixpkgs}/nixos/modules/services/desktops/pipewire/daemon/pipewire.conf.json";
    in lib.recursiveUpdate defaultConf {
      "context.modules" = defaultConf."context.modules" ++ [
        {
          name = "libpipewire-module-echo-cancel";
          args = {
            "source.props" = {
              "node.name" = "EC Source";
            };
            "sink.props" = {
              "node.name" = "EC Sink";
            };
...
```
I wonder if there is a saner way?
