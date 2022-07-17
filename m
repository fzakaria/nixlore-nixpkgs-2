From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tremor-rs: 0.11.6 -> 0.12.4
Date: Sun, 17 Jul 2022 19:15:23 +0000
Message-ID: <181098.c1186592016@nixpkgs.nixlore.dev>
In-Reply-To: <181098@nixpkgs.nixlore.dev>
References: <181098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181098#issuecomment-1186592016
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this should look like
```
  checkFlags = [
    # tries to make a network access
    "--skip=sinks::loki::tests::healthcheck_grafana_cloud"

    # flaky on linux-aarch64
    "--skip=kubernetes::api_watcher::tests::test_stream_errors"

    # flaky on linux-x86_64
    "--skip=sources::socket::test::tcp_with_tls_intermediate_ca"
    "--skip=sources::host_metrics::cgroups::tests::generates_cgroups_metrics"
    "--skip=sources::aws_kinesis_firehose::tests::aws_kinesis_firehose_forwards_events"
    "--skip=sources::aws_kinesis_firehose::tests::aws_kinesis_firehose_forwards_events_gzip_request"
    "--skip=sources::aws_kinesis_firehose::tests::handles_acknowledgement_failure"
  ];
```

replacing the thing after skip with the reference test that fail.
From github I can only see 5 of them failing out of 7
```
       >     connectors::tests::udp::udp_no_bind
       >     connectors::tests::ws::ws_client_bad_config
       >     connectors::tests::ws::wss_server_binary_routing
       >     connectors::tests::ws::wss_server_text_routing
       >     connectors::utils::tls::tests::client_config
       >
```
