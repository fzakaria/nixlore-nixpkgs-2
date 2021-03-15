From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc: fix build input propagation
Date: Mon, 15 Mar 2021 21:35:00 +0000
Message-ID: <116317.c799768362@nixpkgs.nixlore.dev>
In-Reply-To: <116317@nixpkgs.nixlore.dev>
References: <116317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116317#issuecomment-799768362
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>I don't think libgrpc reexports the Abseil symbols, even if you do build with it vendored.

grpc installs those bundled libraries in its lib/ directory.
```
$ ls $(nix-build -A grpc)/lib/libabsl*
/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_bad_optional_access.so	/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_raw_hash_set.so
/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_bad_variant_access.so	/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_raw_logging_internal.so
/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_base.so			/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_spinlock_wait.so
/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_city.so			/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_stacktrace.so
/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_civil_time.so		/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_status.so
/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_cord.so			/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_statusor.so
/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_debugging_internal.so	/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_str_format_internal.so
/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_demangle_internal.so	/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_strings.so
/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_exponential_biased.so	/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_strings_internal.so
/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_graphcycles_internal.so	/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_symbolize.so
/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_hash.so			/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_synchronization.so
/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_hashtablez_sampler.so	/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_throw_delegate.so
/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_int128.so			/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_time.so
/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_log_severity.so		/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_time_zone.so
/nix/store/c9zb03s0jvq2027v91w27xqjp4vmywjl-grpc-1.36.1/lib/libabsl_malloc_internal.so
```
I think that is original issue with murmur, because https://github.com/NixOS/nixpkgs/commit/a526d49118f9fd29c996672920fe0d48c7c72732 uses nixpkgs' re2


>What about trying to use nixpkgs version of abseil?

this should be the right approach, but we can leave for another PR. 
We need to add `-DBUILD_SHARED_LIBS=ON` to abseil cmakeFlags
https://github.com/NixOS/nixpkgs/blob/4d56318fcaf4046e62eb1b1177e584db994f2ade/pkgs/development/libraries/abseil-cpp/default.nix#L14-L16
and offer an static variant for `or-tools`
