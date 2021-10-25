From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "kibana update nodejs 10 -> 14"
Date: Mon, 25 Oct 2021 08:41:32 +0000
Message-ID: <142828.c950672667@nixpkgs.nixlore.dev>
In-Reply-To: <142828@nixpkgs.nixlore.dev>
References: <142828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142828#issuecomment-950672667
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I sanity checked on x86_64-linux to compare:

---

on master (8e18c70837aa01ade3718cd0fd35b649b3a2cf52)
```
❯ nix run -f . kibana7-oss -c kibana --port 1235 --path.data $(mktemp -d)
```
(absolutely no output)

---

on this branch (81905dfa6aa91ea17bc51b52087dba222c563f49)
```
❯ nix run -f . kibana7-oss -c kibana --port 1234 --path.data $(mktemp -d)
  log   [08:40:35.317] [info][plugins-service] Plugin "visTypeXy" is disabled.
  log   [08:40:35.393] [info][plugins-system] Setting up [40] plugins: [usageCollection,telemetryCollectionManager,telemetry,kibanaUsageCollection,securityOss,newsfeed,mapsLegacy,kibanaLegacy,share,legacyExport,embeddable,expressions,data,home,console,apmOss,management,indexPatternManage
ment,advancedSettings,savedObjects,dashboard,visualizations,visTypeVega,visTypeTimelion,timelion,visTypeTable,visTypeMarkdown,tileMap,regionMap,inputControlVis,visualize,esUiShared,bfetch,charts,visTypeVislib,visTypeTimeseries,visTypeTagcloud,visTypeMetric,discover,savedObjectsManagement
]
  log   [08:40:35.530] [info][savedobjects-service] Waiting until all Elasticsearch nodes are compatible with Kibana before starting saved objects migrations...
  log   [08:40:35.550] [error][data][elasticsearch] [ConnectionError]: connect ECONNREFUSED 127.0.0.1:9200
  log   [08:40:35.555] [error][savedobjects-service] Unable to retrieve version information from Elasticsearch nodes.
  log   [08:40:38.044] [error][data][elasticsearch] [ConnectionError]: connect ECONNREFUSED 127.0.0.1:9200
  log   [08:40:40.545] [error][data][elasticsearch] [ConnectionError]: connect ECONNREFUSED 127.0.0.1:9200
  log   [08:40:43.045] [error][data][elasticsearch] [ConnectionError]: connect ECONNREFUSED 127.0.0.1:9200
  log   [08:40:45.545] [error][data][elasticsearch] [ConnectionError]: connect ECONNREFUSED 127.0.0.1:9200
```

(In both cases they fail with "Kibana server is not ready yet" because elasticsearch is not running)
