From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kafka-delta-ingest: init at git-2021-12-08
Date: Thu, 09 Dec 2021 21:36:12 +0000
Message-ID: <149696.rc766172183@nixpkgs.nixlore.dev>
In-Reply-To: <149696.rc766142470@nixpkgs.nixlore.dev>
References: <149696@nixpkgs.nixlore.dev> <149696.rc766142470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149696#discussion_r766172183
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kafka-delta-ingest/default.nix b/pkgs/development/tools/kafka-delta-ingest/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    perl
> +  ];
> +
> +  buildFeatures = [ "dynamic-linking" ];

Yes. Otherwise it tries to build its own librdkafka:

```
  --- stdout
  Cloning librdkafka
  Configuring librdkafka

  --- stderr
  Building and linking librdkafka statically
  Running command: "cp -a librdkafka/. /build/source/target/x86_64-unknown-linux-gnu/release/build/rdkafka-sys-0676a2bdf99e3b39/out" in dir: .
  Running command: "/build/source/target/x86_64-unknown-linux-gnu/release/build/rdkafka-sys-0676a2bdf99e3b39/out/configure --enable-ssl --disable-gssapi --disable-zstd --disable-lz4-ext" in dir: /build/source/target/x86_64-unknown-linux-gnu/release/build/rdkafka-sys-0676a2bdf99e3b39/out
  thread 'main' panicked at 'Command failed with error: No such file or directory (os error 2)', /build/kafka-delta-ingest-git-2021-12-08-vendor.tar.gz/rdkafka-sys/build.rs:36:19
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
