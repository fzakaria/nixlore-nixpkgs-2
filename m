From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskellPackages.graphql-engine: 2.0.5 -> 2.0.7
Date: Tue, 17 Aug 2021 07:02:44 +0000
Message-ID: <134404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134404
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the patch to remove mapKeys completely. Since it now also conflicts in some other files and removing it seemed more clean than patching every import.

Hopefully there will be a new release soon, which will also include the new haddock fixes: https://github.com/hasura/graphql-engine/commit/c1bdc993346c3690ed6fe708cf76959e508b24c6

this is the error, which happens during compilation. no idea where the constructors should come from:
```

src-lib/Hasura/Server/Metrics.hs:22:6: error:
    Not in scope: type constructor or class ‘MetricType’
   |
22 |   -> MetricType -- Metric type, e.g. Counter, Gauge
   |      ^^^^^^^^^^

src-lib/Hasura/Server/Metrics.hs:28:20: error:
    Not in scope: data constructor ‘GaugeType’
   |
28 |     "warp_threads" 'GaugeType ()
   |                    ^^^^^^^^^^

src-lib/Hasura/Server/Metrics.hs:31:29: error:
    Not in scope: data constructor ‘GaugeType’
   |
31 |     "websocket_connections" 'GaugeType ()
   |                             ^^^^^^^^^^

src-lib/Hasura/Server/Metrics.hs:34:28: error:
    Not in scope: data constructor ‘GaugeType’
   |
34 |     "active_subscriptions" 'GaugeType ()
   |                            ^^^^^^^^^^

src-lib/Hasura/Server/Metrics.hs:37:32: error:
    Not in scope: data constructor ‘DistributionType’
    Perhaps you meant ‘Distribution’ (imported from System.Metrics)
   |
37 |     "events_fetched_per_batch" 'DistributionType ()
   |                                ^^^^^^^^^^^^^^^^^

src-lib/Hasura/Server/Metrics.hs:40:38: error:
    Not in scope: data constructor ‘GaugeType’
   |
40 |     "num_event_trigger_http_workers" 'GaugeType ()
   |                                      ^^^^^^^^^^

src-lib/Hasura/Server/Metrics.hs:44:24: error:
    Not in scope: data constructor ‘DistributionType’
    Perhaps you meant ‘Distribution’ (imported from System.Metrics)
   |
44 |     "event_queue_time" 'DistributionType ()
   |                        ^^^^^^^^^^^^^^^^^
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/134404
base-commit: b5c2212cdfceb727b072223e460eb7dcefbc4062
