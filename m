From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] hadoop: add aarch64 support
Date: Thu, 24 Feb 2022 04:05:47 +0000
Message-ID: <158613.c1049473632@nixpkgs.nixlore.dev>
In-Reply-To: <158613@nixpkgs.nixlore.dev>
References: <158613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158613#issuecomment-1049473632
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure!

See https://github.com/ConnorBaker/nixpkgs/commit/799d7434e2a49407b6506cecb21d3f1fd3d3ae4c for the latest.

(I had to wrap `patchelf` in an `optionalString` because that doesn't work on Darwin.)

So here's the latest build on an `x86_64-linux`:
```console
$ nix build github:connorbaker/nixpkgs#hadoop --print-build-logs
hadoop> unpacking sources
hadoop> unpacking source archive /nix/store/57vfasjl07by1fb4krlh9sn4hmz4w5cs-hadoop-3.3.1.tar.gz
hadoop> source root is hadoop-3.3.1
hadoop> setting SOURCE_DATE_EPOCH to timestamp 1623737898 of file hadoop-3.3.1/share/doc/hadoop/project-reports.html
hadoop> patching sources
hadoop> configuring
hadoop> no configure script, doing nothing
hadoop> building
hadoop> no Makefile, doing nothing
hadoop> running tests
hadoop> no Makefile or custom checkPhase, doing nothing
hadoop> installing
hadoop> post-installation fixup
hadoop> shrinking RPATHs of ELF executables and libraries in /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1
hadoop> shrinking /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/lib/native/libnativetask.so.1.0.0
hadoop> shrinking /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/lib/native/libhdfs.so.0.0.0
hadoop> shrinking /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/lib/native/libhadoop.so.1.0.0
hadoop> shrinking /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/lib/native/libhdfspp.so.0.1.0
hadoop> shrinking /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/lib/native/examples/wordcount-nopipe
hadoop> shrinking /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/lib/native/examples/wordcount-part
hadoop> shrinking /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/lib/native/examples/wordcount-simple
hadoop> shrinking /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/lib/native/examples/pipes-sort
hadoop> shrinking /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/bin/test-container-executor
hadoop> shrinking /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/bin/container-executor
hadoop> shrinking /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/bin/oom-listener
hadoop> strip is /nix/store/v5a649mvjkgwcxsjiz6ngw03xhnh7isp-binutils-wrapper-2.35.2/bin/strip
hadoop> stripping (with command strip and flags -S) in /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib  /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/bin
hadoop> patching script interpreter paths in /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/share/hadoop/tools/resourceestimator/bin/stop-estimator.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/share/hadoop/tools/resourceestimator/bin/start-estimator.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/share/hadoop/tools/resourceestimator/bin/estimator.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/share/hadoop/tools/sls/bin/rumen2sls.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/share/hadoop/tools/sls/bin/slsrun.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/share/hadoop/tools/dynamometer/dynamometer-workload/bin/parse-start-timestamp.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/share/hadoop/tools/dynamometer/dynamometer-workload/bin/start-workload.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/share/hadoop/tools/dynamometer/dynamometer-blockgen/bin/generate-block-lists.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/share/hadoop/tools/dynamometer/dynamometer-infra/bin/upload-fsimage.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/share/hadoop/tools/dynamometer/dynamometer-infra/bin/parse-metrics.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/share/hadoop/tools/dynamometer/dynamometer-infra/bin/create-slim-hadoop-tar.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/share/hadoop/tools/dynamometer/dynamometer-infra/bin/start-dynamometer-cluster.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/start-all.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/stop-yarn.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/start-dfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/stop-dfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/hadoop-daemon.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/mr-jobhistory-daemon.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/stop-all.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/kms.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/yarn-daemons.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/stop-secure-dns.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/distribute-exclude.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/workers.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/start-yarn.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/refresh-namenodes.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/start-secure-dns.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/start-balancer.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/stop-balancer.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/yarn-daemon.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/httpfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/hadoop-daemons.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/hdfs-config.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/hadoop-config.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-streaming.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-distcp.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-archive-logs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-gridmix.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-mapreduce.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-azure.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-s3guard.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-kms.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-azure-datalake.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-httpfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-openstack.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-yarn.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-aws.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-kafka.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-rumen.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-archives.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-extras.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-hdfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-aliyun.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/mapred-config.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/hadoop-functions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/tools/hadoop-streaming.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/tools/hadoop-distcp.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/tools/hadoop-archive-logs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/tools/hadoop-gridmix.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/tools/hadoop-sls.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/tools/hadoop-resourceestimator.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/tools/hadoop-dynamometer-blockgen.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/tools/hadoop-dynamometer-workload.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/tools/hadoop-aws.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/tools/hadoop-rumen.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/tools/hadoop-archives.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/tools/hadoop-extras.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/tools/hadoop-dynamometer-infra.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/hadoop-layout.sh.example: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/bin/mapred: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/bin/yarn: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/bin/hadoop: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/bin/hdfs: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/4nmqxajzaf60yjribkgvj5j54x9yvr1r-bash-5.1-p12/bin/bash"
hadoop> checking for references to /build/ in /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1...
hadoop> automatically fixing dependencies for ELF files
hadoop> searching for dependencies of /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/lib/native/libhdfspp.so.0.1.0
hadoop>   libprotobuf.so.18 -> found: /nix/store/n7wm7y0jlppd8hrmbn1gd7f9ji7qrkpg-protobuf-3.7.1/lib/libprotobuf.so.18
hadoop>   libcrypto.so.1.1 -> found: /nix/store/2aprvflf41z1dfma87mzd3md51xm2g71-openssl-1.1.1m/lib/libcrypto.so.1.1
hadoop>   libsasl2.so.2 -> found: /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/lib/native/libsasl2.so.2
hadoop>   libstdc++.so.6 -> found: /nix/store/ndnqiz3nnifj1blhg9q626xlmkqq1nmh-gcc-10.3.0-lib/lib/libstdc++.so.6
hadoop> setting RPATH to: /nix/store/n7wm7y0jlppd8hrmbn1gd7f9ji7qrkpg-protobuf-3.7.1/lib:/nix/store/2aprvflf41z1dfma87mzd3md51xm2g71-openssl-1.1.1m/lib:/nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/lib/native:/nix/store/ndnqiz3nnifj1blhg9q626xlmkqq1nmh-gcc-10.3.0-lib/lib
hadoop> searching for dependencies of /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/lib/native/libhadoop.so.1.0.0
hadoop> searching for dependencies of /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/lib/native/libhdfs.so.0.0.0
hadoop>   libjvm.so -> found: /nix/store/kylb9qkyg5njrkln7fpx5lpb4qidnjvg-openjdk-headless-11.0.12+7/lib/openjdk/lib/server/libjvm.so
hadoop> setting RPATH to: /nix/store/kylb9qkyg5njrkln7fpx5lpb4qidnjvg-openjdk-headless-11.0.12+7/lib/openjdk/lib/server
hadoop> searching for dependencies of /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/lib/native/libnativetask.so.1.0.0
hadoop>   libz.so.1 -> found: /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/lib/native/libz.so.1
hadoop>   libsnappy.so.1 -> found: /nix/store/4i9d1kj13qw0fm1f05zcga715ld3cfp9-snappy-1.1.9/lib/libsnappy.so.1
hadoop>   libjvm.so -> found: /nix/store/kylb9qkyg5njrkln7fpx5lpb4qidnjvg-openjdk-headless-11.0.12+7/lib/openjdk/lib/server/libjvm.so
hadoop>   libstdc++.so.6 -> found: /nix/store/ndnqiz3nnifj1blhg9q626xlmkqq1nmh-gcc-10.3.0-lib/lib/libstdc++.so.6
hadoop> setting RPATH to: /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/lib/native:/nix/store/4i9d1kj13qw0fm1f05zcga715ld3cfp9-snappy-1.1.9/lib:/nix/store/kylb9qkyg5njrkln7fpx5lpb4qidnjvg-openjdk-headless-11.0.12+7/lib/openjdk/lib/server:/nix/store/ndnqiz3nnifj1blhg9q626xlmkqq1nmh-gcc-10.3.0-lib/lib
hadoop> searching for dependencies of /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/lib/native/examples/pipes-sort
hadoop>   libcrypto.so.1.1 -> found: /nix/store/2aprvflf41z1dfma87mzd3md51xm2g71-openssl-1.1.1m/lib/libcrypto.so.1.1
hadoop>   libstdc++.so.6 -> found: /nix/store/ndnqiz3nnifj1blhg9q626xlmkqq1nmh-gcc-10.3.0-lib/lib/libstdc++.so.6
hadoop> setting RPATH to: /nix/store/2aprvflf41z1dfma87mzd3md51xm2g71-openssl-1.1.1m/lib:/nix/store/ndnqiz3nnifj1blhg9q626xlmkqq1nmh-gcc-10.3.0-lib/lib
hadoop> searching for dependencies of /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/lib/native/examples/wordcount-simple
hadoop>   libcrypto.so.1.1 -> found: /nix/store/2aprvflf41z1dfma87mzd3md51xm2g71-openssl-1.1.1m/lib/libcrypto.so.1.1
hadoop>   libstdc++.so.6 -> found: /nix/store/ndnqiz3nnifj1blhg9q626xlmkqq1nmh-gcc-10.3.0-lib/lib/libstdc++.so.6
hadoop> setting RPATH to: /nix/store/2aprvflf41z1dfma87mzd3md51xm2g71-openssl-1.1.1m/lib:/nix/store/ndnqiz3nnifj1blhg9q626xlmkqq1nmh-gcc-10.3.0-lib/lib
hadoop> searching for dependencies of /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/lib/native/examples/wordcount-part
hadoop>   libcrypto.so.1.1 -> found: /nix/store/2aprvflf41z1dfma87mzd3md51xm2g71-openssl-1.1.1m/lib/libcrypto.so.1.1
hadoop>   libstdc++.so.6 -> found: /nix/store/ndnqiz3nnifj1blhg9q626xlmkqq1nmh-gcc-10.3.0-lib/lib/libstdc++.so.6
hadoop> setting RPATH to: /nix/store/2aprvflf41z1dfma87mzd3md51xm2g71-openssl-1.1.1m/lib:/nix/store/ndnqiz3nnifj1blhg9q626xlmkqq1nmh-gcc-10.3.0-lib/lib
hadoop> searching for dependencies of /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/lib/native/examples/wordcount-nopipe
hadoop>   libcrypto.so.1.1 -> found: /nix/store/2aprvflf41z1dfma87mzd3md51xm2g71-openssl-1.1.1m/lib/libcrypto.so.1.1
hadoop>   libstdc++.so.6 -> found: /nix/store/ndnqiz3nnifj1blhg9q626xlmkqq1nmh-gcc-10.3.0-lib/lib/libstdc++.so.6
hadoop> setting RPATH to: /nix/store/2aprvflf41z1dfma87mzd3md51xm2g71-openssl-1.1.1m/lib:/nix/store/ndnqiz3nnifj1blhg9q626xlmkqq1nmh-gcc-10.3.0-lib/lib
hadoop> searching for dependencies of /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/bin/oom-listener
hadoop> searching for dependencies of /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/bin/container-executor
hadoop>   libcrypto.so.1.1 -> found: /nix/store/2aprvflf41z1dfma87mzd3md51xm2g71-openssl-1.1.1m/lib/libcrypto.so.1.1
hadoop> setting RPATH to: /nix/store/2aprvflf41z1dfma87mzd3md51xm2g71-openssl-1.1.1m/lib
hadoop> searching for dependencies of /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/bin/test-container-executor
hadoop>   libcrypto.so.1.1 -> found: /nix/store/2aprvflf41z1dfma87mzd3md51xm2g71-openssl-1.1.1m/lib/libcrypto.so.1.1
hadoop> setting RPATH to: /nix/store/2aprvflf41z1dfma87mzd3md51xm2g71-openssl-1.1.1m/lib
```
And here's the same build on the latest on `aarch64-darwin`:
```console
$ nix build .#hadoop --print-build-logs 
hadoop> unpacking sources
hadoop> unpacking source archive /nix/store/7i751wf2lyx1rfkm2207rb51vbckzch5-hadoop-3.3.1-aarch64.tar.gz
hadoop> source root is hadoop-3.3.1
hadoop> setting SOURCE_DATE_EPOCH to timestamp 1623758040 of file hadoop-3.3.1/share/doc/hadoop/project-reports.html
hadoop> patching sources
hadoop> updateAutotoolsGnuConfigScriptsPhase
hadoop> configuring
hadoop> no configure script, doing nothing
hadoop> building
hadoop> no Makefile, doing nothing
hadoop> running tests
hadoop> no Makefile or custom checkPhase, doing nothing
hadoop> installing
hadoop> post-installation fixup
hadoop> strip is /nix/store/km02igh4pshp20d0wn89rf5jjfxcm8v5-clang-wrapper-11.1.0/bin/strip
hadoop> stripping (with command strip and flags -S) in /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib  /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/bin
hadoop> patching script interpreter paths in /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/bin/mapred: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/bin/yarn: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/bin/hadoop: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/bin/hdfs: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/tools/hadoop-extras.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/tools/hadoop-distcp.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/tools/hadoop-archive-logs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/tools/hadoop-sls.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/tools/hadoop-resourceestimator.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/tools/hadoop-dynamometer-infra.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/tools/hadoop-rumen.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/tools/hadoop-dynamometer-blockgen.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/tools/hadoop-streaming.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/tools/hadoop-aws.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/tools/hadoop-dynamometer-workload.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/tools/hadoop-archives.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/tools/hadoop-gridmix.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/hadoop-config.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/hadoop-layout.sh.example: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/hadoop-functions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-extras.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-s3guard.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-distcp.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-kms.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-openstack.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-archive-logs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-mapreduce.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-httpfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-azure-datalake.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-azure.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-rumen.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-yarn.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-streaming.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-aws.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-kafka.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-aliyun.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-hdfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-archives.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/shellprofile.d/hadoop-gridmix.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/hdfs-config.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/libexec/mapred-config.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/yarn-daemon.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/yarn-daemons.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/distribute-exclude.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/start-yarn.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/start-all.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/mr-jobhistory-daemon.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/kms.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/workers.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/stop-dfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/start-secure-dns.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/stop-balancer.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/stop-secure-dns.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/start-dfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/httpfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/stop-yarn.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/start-balancer.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/hadoop-daemons.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/hadoop-daemon.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/refresh-namenodes.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/sbin/stop-all.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/share/hadoop/tools/sls/bin/rumen2sls.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/share/hadoop/tools/sls/bin/slsrun.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/share/hadoop/tools/dynamometer/dynamometer-infra/bin/upload-fsimage.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/share/hadoop/tools/dynamometer/dynamometer-infra/bin/create-slim-hadoop-tar.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/share/hadoop/tools/dynamometer/dynamometer-infra/bin/parse-metrics.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/share/hadoop/tools/dynamometer/dynamometer-infra/bin/start-dynamometer-cluster.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/share/hadoop/tools/dynamometer/dynamometer-blockgen/bin/generate-block-lists.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/share/hadoop/tools/dynamometer/dynamometer-workload/bin/start-workload.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/share/hadoop/tools/dynamometer/dynamometer-workload/bin/parse-start-timestamp.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/share/hadoop/tools/resourceestimator/bin/stop-estimator.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/share/hadoop/tools/resourceestimator/bin/estimator.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
hadoop> /nix/store/g1bkm13bdn7a2im98ijwkgx7vbwfsgl3-hadoop-3.3.1/lib/hadoop-3.3.1/share/hadoop/tools/resourceestimator/bin/start-estimator.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/m0nsx4ai768kjp9c40vhkpj9pxlii46m-bash-5.1-p12/bin/bash"
```
On `x86_64-linux` we see
```console
$ ./result/bin/hadoop checknative -a
WARNING: log4j.properties is not found. HADOOP_CONF_DIR may be incomplete.
2022-02-24 03:57:41,976 INFO  [main] bzip2.Bzip2Factory (Bzip2Factory.java:isNativeBzip2Loaded(61)) - Successfully loaded & initialized native-bzip2 library system-native
2022-02-24 03:57:41,978 INFO  [main] zlib.ZlibFactory (ZlibFactory.java:loadNativeZLib(59)) - Successfully loaded & initialized native-zlib library
2022-02-24 03:57:41,981 WARN  [main] erasurecode.ErasureCodeNative (ErasureCodeNative.java:<clinit>(49)) - Loading ISA-L failed: Failed to load libisal.so.2 (libisal.so.2: cannot open shared object file: No such file or directory)
2022-02-24 03:57:41,981 WARN  [main] erasurecode.ErasureCodeNative (ErasureCodeNative.java:<clinit>(55)) - ISA-L support is not available in your platform... using builtin-java codec where applicable
2022-02-24 03:57:42,002 INFO  [main] nativeio.NativeIO (NativeIO.java:isPmdkAvailable(192)) - The native code was built without PMDK support.
Native library checking:
hadoop:  true /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/lib/native/libhadoop.so.1.0.0
zlib:    true /nix/store/bqjh8dc6m5plswxrmmn9x4cpxrrw94lv-zlib-1.2.11/lib/libz.so.1
zstd  :  true /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/lib/native/libzstd.so.1
bzip2:   true /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/lib/native/libbz2.so.1
openssl: true /nix/store/i9pg1y2ki390xp6ypcpglzqk92slr6bd-hadoop-3.3.1/lib/hadoop-3.3.1/lib/native/libcrypto.so
ISA-L:   false Loading ISA-L failed: Failed to load libisal.so.2 (libisal.so.2: cannot open shared object file: No such file or directory)
PMDK:    false The native code was built without PMDK support.
2022-02-24 03:57:42,007 INFO  [main] util.ExitUtil (ExitUtil.java:terminate(210)) - Exiting with status 1: ExitException
```
while on `aarch64-darwin` we have
```console
$ ./result/bin/hadoop checknative -a
WARNING: log4j.properties is not found. HADOOP_CONF_DIR may be incomplete.
2022-02-23 23:03:11,804 WARN  [main] util.NativeCodeLoader (NativeCodeLoader.java:<clinit>(60)) - Unable to load native-hadoop library for your platform... using builtin-java classes where applicable
Native library checking:
hadoop:  false 
zlib:    false 
zstd  :  false 
bzip2:   false 
openssl: false 
ISA-L:   false 
PMDK:    false 
2022-02-23 23:03:11,924 INFO  [main] util.ExitUtil (ExitUtil.java:terminate(210)) - Exiting with status 1: ExitException
```
I've talked (a little bit) previously with people about how to do the same patching on macOS but I can't find my notes on it at the moment. If you happen to know what commands would be needed to help Hadoop find the libraries, let me know!
