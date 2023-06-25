From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update: otel-cli 0.2.0 -> 0.3.0
Date: Sun, 25 Jun 2023 16:08:21 +0000
Message-ID: <235060.r1497123128@nixpkgs.nixlore.dev>
In-Reply-To: <235060@nixpkgs.nixlore.dev>
References: <235060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235060#pullrequestreview-1497123128
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when trying to build this locally some tests fail, do you know why?
```
running tests
--- FAIL: TestOtelCli (1.28s)
    main_test.go:68: Running 16 test suites and 38 fixtures.
    main_test.go:401: [nothing configured] starting OTLP server on "127.0.0.1:39707"
    main_test.go:445: [nothing configured] going to exec 'env -i PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli status'
    main_test.go:401: [minimum configuration (recording, grpc)] starting OTLP server on "127.0.0.1:36167"
    main_test.go:445: [minimum configuration (recording, grpc)] going to exec 'env -i PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli status --endpoint 127.0.0.1:36167'
    main_test.go:499: [minimum configuration (recording, grpc)] test gathered 1 span(s)
    main_test.go:401: [minimum configuration (recording, http)] starting OTLP server on "127.0.0.1:41143"
    main_test.go:445: [minimum configuration (recording, http)] going to exec 'env -i PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli status --endpoint http://127.0.0.1:41143'
    main_test.go:499: [minimum configuration (recording, http)] test gathered 1 span(s)
    main_test.go:401: [minimum configuration (tls, no-verify, recording, grpc)] starting OTLP server on "127.0.0.1:37087"
    main_test.go:445: [minimum configuration (tls, no-verify, recording, grpc)] going to exec 'env -i PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli status --endpoint https://127.0.0.1:37087 --protocol grpc --verbose --fail --no-tls-verify'
    main_test.go:499: [minimum configuration (tls, no-verify, recording, grpc)] test gathered 1 span(s)
    main_test.go:401: [minimum configuration (tls, no-verify, recording, https)] starting OTLP server on "127.0.0.1:37309"
    main_test.go:445: [minimum configuration (tls, no-verify, recording, https)] going to exec 'env -i PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli status --endpoint https://127.0.0.1:37309 --tls-no-verify'
    main_test.go:499: [minimum configuration (tls, no-verify, recording, https)] test gathered 1 span(s)
    main_test.go:401: [minimum configuration (tls, client cert auth, recording, grpc)] starting OTLP server on "127.0.0.1:34551"
    main_test.go:445: [minimum configuration (tls, client cert auth, recording, grpc)] going to exec 'env -i PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli status --endpoint https://127.0.0.1:34551 --protocol grpc --verbose --fail --tls-ca-cert /tmp/otel-cli-test-ca-cert-pem2868349462 --tls-client-cert /tmp/otel-cli-test-client-cert-pem2680232604 --tls-client-key /tmp/otel-cli-test-client-privkey-pem3644874625'
    main_test.go:499: [minimum configuration (tls, client cert auth, recording, grpc)] test gathered 1 span(s)
    main_test.go:401: [minimum configuration (tls, client cert auth, recording, https)] starting OTLP server on "127.0.0.1:45823"
    main_test.go:445: [minimum configuration (tls, client cert auth, recording, https)] going to exec 'env -i PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli status --endpoint https://127.0.0.1:45823 --verbose --fail --tls-ca-cert /tmp/otel-cli-test-ca-cert-pem2868349462 --tls-client-cert /tmp/otel-cli-test-client-cert-pem2680232604 --tls-client-key /tmp/otel-cli-test-client-privkey-pem3644874625'
    main_test.go:499: [minimum configuration (tls, client cert auth, recording, https)] test gathered 1 span(s)
    main_test.go:401: [timeout with no server] starting OTLP server on "127.0.0.1:33371"
    main_test.go:445: [timeout with no server] going to exec 'env -i OTEL_EXPORTER_OTLP_ENDPOINT=127.0.0.1:33371 PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli span --timeout 1s'
    main_test.go:450: [timeout with no server] executing command failed: signal: killed
    main_test.go:401: [syntax errors in environment variables cause the command to fail] starting OTLP server on "127.0.0.1:34279"
    main_test.go:445: [syntax errors in environment variables cause the command to fail] going to exec 'env -i OTEL_EXPORTER_OTLP_ENDPOINT=127.0.0.1:34279 OTEL_CLI_VERBOSE=lmao PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli span --fail --verbose'
    main_test.go:450: [syntax errors in environment variables cause the command to fail] executing command failed: exit status 1
    main_test.go:401: [https:// should fail when TLS is not available] starting OTLP server on "127.0.0.1:36827"
    main_test.go:445: [https:// should fail when TLS is not available] going to exec 'env -i PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli status --endpoint https://127.0.0.1:36827'
    main_test.go:401: [#189 otel-cli exec sets span start time earlier than end time] starting OTLP server on "127.0.0.1:34303"
    main_test.go:445: [#189 otel-cli exec sets span start time earlier than end time] going to exec 'env -i PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli exec --endpoint 127.0.0.1:34303 sleep 0.01'
    main_test.go:450: [#189 otel-cli exec sets span start time earlier than end time] executing command failed: exit status 255
    main_test.go:499: [#189 otel-cli exec sets span start time earlier than end time] test gathered 1 span(s)
    main_test.go:193: [#189 otel-cli exec sets span start time earlier than end time] command failed is true but expected false
    main_test.go:153: otel-cli process failed unexpectedly, will not test values from it
    main_test.go:401: [#181 OTEL_ envvars should persist through to otel-cli exec] starting OTLP server on "127.0.0.1:36515"
    main_test.go:445: [#181 OTEL_ envvars should persist through to otel-cli exec] going to exec 'env -i OTEL_EXPORTER_OTLP_ENDPOINT=127.0.0.1:36515 OTEL_EXPORTER_OTLP_CERTIFICATE=/tmp/otel-cli-test-ca-cert-pem2868349462 X_WHATEVER=whatever OTEL_FAKE_VARIABLE=fake value PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli status'
    main_test.go:499: [#181 OTEL_ envvars should persist through to otel-cli exec] test gathered 1 span(s)
    main_test.go:401: [#200 custom trace path in general endpoint gets signal path appended] starting OTLP server on "127.0.0.1:42985"
    main_test.go:445: [#200 custom trace path in general endpoint gets signal path appended] going to exec 'env -i PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli status --endpoint http://127.0.0.1:42985/mycollector'
    main_test.go:499: [#200 custom trace path in general endpoint gets signal path appended] test gathered 1 span(s)
    main_test.go:401: [#200 custom trace path on signal endpoint does not get modified] starting OTLP server on "127.0.0.1:36577"
    main_test.go:445: [#200 custom trace path on signal endpoint does not get modified] going to exec 'env -i PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli status --traces-endpoint http://127.0.0.1:36577/mycollector/x/1'
    main_test.go:499: [#200 custom trace path on signal endpoint does not get modified] test gathered 1 span(s)
    main_test.go:401: [otel-cli span (unconfigured, non-recording)] starting OTLP server on "127.0.0.1:39263"
    main_test.go:445: [otel-cli span (unconfigured, non-recording)] going to exec 'env -i PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli span --service main_test.go --name test-span-123 --kind server'
    main_test.go:401: [load a json config file] starting OTLP server on "127.0.0.1:40655"
    main_test.go:445: [load a json config file] going to exec 'env -i OTEL_EXPORTER_OTLP_ENDPOINT=127.0.0.1:40655 PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli status --config example-config.json'
    main_test.go:499: [load a json config file] test gathered 1 span(s)
    main_test.go:401: [otel-cli span (recording)] starting OTLP server on "127.0.0.1:40753"
    main_test.go:445: [otel-cli span (recording)] going to exec 'env -i OTEL_EXPORTER_OTLP_ENDPOINT=127.0.0.1:40753 PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli span --service main_test.go --name test-span-123 --kind server'
    main_test.go:499: [otel-cli span (recording)] test gathered 1 span(s)
    main_test.go:401: [otel-cli span with envvar service name and attributes (recording)] starting OTLP server on "127.0.0.1:38811"
    main_test.go:445: [otel-cli span with envvar service name and attributes (recording)] going to exec 'env -i OTEL_EXPORTER_OTLP_ENDPOINT=127.0.0.1:38811 OTEL_CLI_SERVICE_NAME=test-service-abc123 OTEL_CLI_ATTRIBUTES=cafe=deadbeef,abc=123 OTEL_RESOURCE_ATTRIBUTES=foo.bar=baz PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli span --name test-span-service-name-and-attrs --kind server'
    main_test.go:499: [otel-cli span with envvar service name and attributes (recording)] test gathered 1 span(s)
    main_test.go:401: [otel-cli span with envvar service name (recording)] starting OTLP server on "127.0.0.1:33475"
    main_test.go:445: [otel-cli span with envvar service name (recording)] going to exec 'env -i OTEL_SERVICE_NAME=test-service-123abc OTEL_EXPORTER_OTLP_ENDPOINT=127.0.0.1:33475 PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli span'
    main_test.go:499: [otel-cli span with envvar service name (recording)] test gathered 1 span(s)
    main_test.go:401: [otel-cli span --print-tp (non-recording)] starting OTLP server on "127.0.0.1:36579"
    main_test.go:445: [otel-cli span --print-tp (non-recording)] going to exec 'env -i TRACEPARENT=00-f6c109f48195b451c4def6ab32f47b61-a5d2a35f2483004e-01 PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli span --tp-print'
    main_test.go:401: [otel-cli span --tp-print --tp-export (non-recording)] starting OTLP server on "127.0.0.1:35713"
    main_test.go:445: [otel-cli span --tp-print --tp-export (non-recording)] going to exec 'env -i TRACEPARENT=00-f6c109f48195b451c4def6ab32f47b61-a5d2a35f2483004e-01 PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli span --tp-print --tp-export'
    main_test.go:122: [otel-cli span background (nonrecording)] fixture "otel-cli span background (nonrecording)" backgrounded
    main_test.go:401: [otel-cli span background (nonrecording)] starting OTLP server on "127.0.0.1:45283"
    main_test.go:401: [otel-cli span event] starting OTLP server on "127.0.0.1:40891"
    main_test.go:445: [otel-cli span event] going to exec 'env -i PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli span event --name an event happened --attrs ima=now,mondai=problem --sockdir .'
    main_test.go:445: [otel-cli span background (nonrecording)] going to exec 'env -i PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli span background --timeout 1s --sockdir .'
    main_test.go:401: [otel-cli span end] starting OTLP server on "127.0.0.1:43887"
    main_test.go:445: [otel-cli span end] going to exec 'env -i PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli span end --sockdir .'
    main_test.go:122: [otel-cli span background (recording)] fixture "otel-cli span background (recording)" backgrounded
    main_test.go:401: [otel-cli span background (recording)] starting OTLP server on "127.0.0.1:44459"
    main_test.go:401: [otel-cli span event] starting OTLP server on "127.0.0.1:34765"
    main_test.go:445: [otel-cli span background (recording)] going to exec 'env -i OTEL_EXPORTER_OTLP_ENDPOINT=127.0.0.1:44459 PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli span background --timeout 1s --sockdir . --attrs abc=def'
    main_test.go:445: [otel-cli span event] going to exec 'env -i PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli span event --name an event happened --attrs ima=now,mondai=problem --sockdir .'
    main_test.go:401: [otel-cli span end] starting OTLP server on "127.0.0.1:45365"
    main_test.go:445: [otel-cli span end] going to exec 'env -i PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli span end --sockdir . --status-code error --status-description I can't do that Dave.'
    main_test.go:499: [otel-cli span background (recording)] test gathered 1 span(s)
    main_test.go:401: [otel-cli span exec echo] starting OTLP server on "127.0.0.1:33033"
    main_test.go:445: [otel-cli span exec echo] going to exec 'env -i OTEL_EXPORTER_OTLP_ENDPOINT=127.0.0.1:33033 TRACEPARENT=00-edededededededededededededed9000-edededededededed-01 PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli exec --service main_test.go --name test-span-123 --kind server echo'
    main_test.go:450: [otel-cli span exec echo] executing command failed: exit status 255
    main_test.go:499: [otel-cli span exec echo] test gathered 1 span(s)
    main_test.go:193: [otel-cli span exec echo] command failed is true but expected false
    main_test.go:153: otel-cli process failed unexpectedly, will not test values from it
    main_test.go:401: [otel-cli span exec (nested)] starting OTLP server on "127.0.0.1:34627"
    main_test.go:445: [otel-cli span exec (nested)] going to exec 'env -i PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli exec --name outer --endpoint 127.0.0.1:34627 --fail --verbose -- ./otel-cli exec --name inner --endpoint 127.0.0.1:34627 --tp-required --fail --verbose echo hello world'
    main_test.go:450: [otel-cli span exec (nested)] executing command failed: exit status 255
    main_test.go:499: [otel-cli span exec (nested)] test gathered 2 span(s)
    main_test.go:193: [otel-cli span exec (nested)] command failed is true but expected false
    main_test.go:153: otel-cli process failed unexpectedly, will not test values from it
    main_test.go:401: [--protocol grpc] starting OTLP server on "127.0.0.1:41447"
    main_test.go:445: [--protocol grpc] going to exec 'env -i PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli status --endpoint 127.0.0.1:41447 --protocol grpc'
    main_test.go:499: [--protocol grpc] test gathered 1 span(s)
    main_test.go:401: [--protocol http/protobuf] starting OTLP server on "127.0.0.1:43267"
    main_test.go:445: [--protocol http/protobuf] going to exec 'env -i PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli status --endpoint http://127.0.0.1:43267 --protocol http/protobuf'
    main_test.go:499: [--protocol http/protobuf] test gathered 1 span(s)
    main_test.go:401: [protocol: bad config] starting OTLP server on "127.0.0.1:44845"
    main_test.go:445: [protocol: bad config] going to exec 'env -i PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli status --endpoint 127.0.0.1:44845 --protocol xxx --verbose --fail'
    main_test.go:450: [protocol: bad config] executing command failed: exit status 1
    main_test.go:401: [OTEL_EXPORTER_OTLP_PROTOCOL grpc] starting OTLP server on "127.0.0.1:40033"
    main_test.go:445: [OTEL_EXPORTER_OTLP_PROTOCOL grpc] going to exec 'env -i OTEL_EXPORTER_OTLP_PROTOCOL=grpc PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli status --endpoint http://127.0.0.1:40033'
    main_test.go:499: [OTEL_EXPORTER_OTLP_PROTOCOL grpc] test gathered 1 span(s)
    main_test.go:401: [OTEL_EXPORTER_OTLP_PROTOCOL http/protobuf] starting OTLP server on "127.0.0.1:41789"
    main_test.go:445: [OTEL_EXPORTER_OTLP_PROTOCOL http/protobuf] going to exec 'env -i OTEL_EXPORTER_OTLP_PROTOCOL=http/protobuf PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli status --endpoint http://127.0.0.1:41789'
    main_test.go:499: [OTEL_EXPORTER_OTLP_PROTOCOL http/protobuf] test gathered 1 span(s)
    main_test.go:401: [OTEL_EXPORTER_OTLP_PROTOCOL: bad config] starting OTLP server on "127.0.0.1:44333"
    main_test.go:445: [OTEL_EXPORTER_OTLP_PROTOCOL: bad config] going to exec 'env -i OTEL_EXPORTER_OTLP_PROTOCOL=roflcopter PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli status --endpoint http://127.0.0.1:44333 --fail --verbose'
    main_test.go:450: [OTEL_EXPORTER_OTLP_PROTOCOL: bad config] executing command failed: exit status 1
    main_test.go:401: [forced trace & span ids] starting OTLP server on "127.0.0.1:44171"
    main_test.go:445: [forced trace & span ids] going to exec 'env -i PATH=/nix/store/kg4g2zmpsbcnx685ld7j4glvrdkm2w5y-getent-glibc-2.37-8/bin ./otel-cli status --endpoint 127.0.0.1:44171 --force-trace-id 00112233445566778899aabbccddeeff --force-span-id beefcafefacedead'
    main_test.go:499: [forced trace & span ids] test gathered 1 span(s)
FAIL
FAIL    github.com/equinix-labs/otel-cli        1.286s
FAIL
```
