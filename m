From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prometheus-rspamd-exporter broken on 22.11 and unstable
Date: Thu, 12 Jan 2023 18:44:55 +0000
Message-ID: <210390.c1380857537@nixpkgs.nixlore.dev>
In-Reply-To: <210390@nixpkgs.nixlore.dev>
References: <210390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210390#issuecomment-1380857537
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could probably change this line
https://github.com/NixOS/nixpkgs/blob/21fa97f48b755ad898ad5bc4e72c0ea2c69a20ef/nixos/modules/services/monitoring/prometheus/exporters/rspamd.nix#L12
to
```
 modules.default.metrics = (map (path: {
```
This is really hard to patch after-the-fact outside of Nixpkgs without copy-pasting basically the whole module. This is the module I would think to write as a workaround:
long code block
```nix
{ lib, config, pkgs, ... }: {
  systemd.services.prometheus-rpsamd-exporter.serviceConfig.ExecStart = let
    cfg = config.services.prometheus.exporters.rspamd;

    mkFile = conf:
      pkgs.writeText "rspamd-exporter-config.yml" (builtins.toJSON conf);

    generateConfig = extraLabels: {
      modules.default.metrics = (map (path: {
        name = "rspamd_${replaceStrings [ "[" "." " " "]" "\\" "'" ] [ "_" "_" "_" "" "" "" ] path}";
        path = "{ .${path} }";
        labels = extraLabels;
      }) [
        "actions['add\\ header']"
        "actions['no\\ action']"
        "actions['rewrite\\ subject']"
        "actions['soft\\ reject']"
        "actions.greylist"
        "actions.reject"
        "bytes_allocated"
        "chunks_allocated"
        "chunks_freed"
        "chunks_oversized"
        "connections"
        "control_connections"
        "ham_count"
        "learned"
        "pools_allocated"
        "pools_freed"
        "read_only"
        "scanned"
        "shared_chunks_allocated"
        "spam_count"
        "total_learns"
      ]) ++ [{
        name = "rspamd_statfiles";
        type = "object";
        path = "{.statfiles[*]}";
        labels = recursiveUpdate {
          symbol = "{.symbol}";
          type = "{.type}";
        } extraLabels;
        values = {
          revision = "{.revision}";
          size = "{.size}";
          total = "{.total}";
          used = "{.used}";
          languages = "{.languages}";
          users = "{.users}";
        };
      }];
    };
  in
   lib.mkForce ''
      ${pkgs.prometheus-json-exporter}/bin/json_exporter \
        --config.file ${mkFile (generateConfig cfg.extraLabels)} \
        --web.listen-address "${cfg.listenAddress}:${toString cfg.port}" \
        ${concatStringsSep " \\\n  " cfg.extraFlags}
  '';
}
```
