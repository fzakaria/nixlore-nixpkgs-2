From: "c4710n" <c4710n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plausible: clickhouse database gets very big
Date: Wed, 18 Oct 2023 01:23:39 +0000
Message-ID: <196935.c1767451038@nixpkgs.nixlore.dev>
In-Reply-To: <196935@nixpkgs.nixlore.dev>
References: <196935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196935#issuecomment-1767451038
X-GitHub-Login: c4710n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a related article - https://theorangeone.net/posts/calming-down-clickhouse/, it tunes ClickHouse for small use case, disregarding the potential issues with Plausible.

Perhaps we can add some reasonable default values through `users.d` or `config.d`.

---

Currently, I'm using:
```nix
{
  environment.etc = {
    "clickhouse-server/users.d/disable-logging-query.xml" = {
      text = ''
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
    "clickhouse-server/config.d/reduce-logging.xml" = {
      text = ''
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
    };
  };
}
```
