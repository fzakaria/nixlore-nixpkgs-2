From: "xvello" <xvello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clickhouse: errors while starting up on aarch64
Date: Mon, 20 Nov 2023 12:52:11 +0000
Message-ID: <245024.c1819009418@nixpkgs.nixlore.dev>
In-Reply-To: <245024@nixpkgs.nixlore.dev>
References: <245024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245024#issuecomment-1819009418
X-GitHub-Login: xvello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to plausible, CH's default configuration has a pretty high CPU baseline churning self-reporting data, plausible recommends these settings, that I translated in nix:
```
  environment.etc = {
    # From https://github.com/plausible/hosting/tree/master/clickhouse
    "clickhouse-server/config.d/nologs.xml".text = ''
      <clickhouse>
          <logger>
              <level>warning</level>
              <console>true</console>
          </logger>
          <query_thread_log remove="remove"/>
          <query_log remove="remove"/>
          <text_log remove="remove"/>
          <trace_log remove="remove"/>
          <metric_log remove="remove"/>
          <asynchronous_metric_log remove="remove"/>
          <session_log remove="remove"/>
          <part_log remove="remove"/>
      </clickhouse>
    '';
    "clickhouse-server/users.d/nologs.xml".text = ''
      <clickhouse>
          <profiles>
              <default>
                  <log_queries>0</log_queries>
                  <log_query_threads>0</log_query_threads>
              </default>
          </profiles>
      </clickhouse>
    '';
  };
```
Might be worth integrating in the `services.clickhouse.` module on the next release.
