From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grafana-agent: ships without web ui
Date: Wed, 02 Aug 2023 09:52:43 +0000
Message-ID: <246742.c1661906660@nixpkgs.nixlore.dev>
In-Reply-To: <246742@nixpkgs.nixlore.dev>
References: <246742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246742#issuecomment-1661906660
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we should probably have a second NixOS module for flow mode, it's very different and the existing config structure doesn't make much sense - for now I just did ship my own custom systemd unit for it:

```nix
  systemd.services.grafana-agent-flow = {
    wantedBy = [ "multi-user.target" ];
    environment.AGENT_MODE = "flow";
    serviceConfig =
      let
        configFile = (pkgs.writeText "config.river" ''
          prometheus.remote_write "vm" {
            endpoint {
              url = "http://localhost:8428/vm/api/v1/write"
            }
          }

          prometheus.scrape "example" {
            targets = [{
              __address__ = "example.com:80",
            }]

            forward_to = [prometheus.remote_write.vm.receiver]
          }
        '');
      in
      {
        ExecStart = "${lib.getExe pkgs.grafana-agent} run ${configFile} --storage.path /var/lib/grafana-agent-flow";
        Restart = "always";
        DynamicUser = true;
        RestartSec = 2;
        StateDirectory = "grafana-agent-flow";
        Type = "simple";
      };
  };
```

But yeah, without the web ui it's quite annoying to debug, so we should probably get that sorted out first, before providing a module and getting more people to use it.
