From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobufc: 1.4.1 -> unstable-2023-07-08
Date: Thu, 10 Aug 2023 12:52:02 +0000
Message-ID: <248306.c1673161256@nixpkgs.nixlore.dev>
In-Reply-To: <248306@nixpkgs.nixlore.dev>
References: <248306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248306#issuecomment-1673161256
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ cat /nix/store/hxzd4p4qr4fx3x12vhvv5fxlvzw5wk9f-protobuf-3.23.4/lib/pkgconfig/protobuf.pc
prefix=/nix/store/hxzd4p4qr4fx3x12vhvv5fxlvzw5wk9f-protobuf-3.23.4
exec_prefix=/nix/store/hxzd4p4qr4fx3x12vhvv5fxlvzw5wk9f-protobuf-3.23.4
libdir=/nix/store/hxzd4p4qr4fx3x12vhvv5fxlvzw5wk9f-protobuf-3.23.4/lib
includedir=/nix/store/hxzd4p4qr4fx3x12vhvv5fxlvzw5wk9f-protobuf-3.23.4/include

Name: Protocol Buffers
Description: Google's Data Interchange Format
Version: 23.4.0
Requires: absl_absl_check absl_absl_log absl_algorithm absl_base absl_bind_front absl_bits absl_btree absl_cleanup absl_cord absl_core_headers absl_debugging absl_die_if_null absl_dynamic_annotations absl_flags absl_flat_hash_map absl_flat_hash_set absl_function_ref absl_hash absl_layout absl_log_initialize absl_log_severity absl_memory absl_node_hash_map absl_node_hash_set absl_optional absl_span absl_status absl_statusor absl_strings absl_synchronization absl_time absl_type_traits absl_utility absl_variant utf8_range
Libs: -L${libdir} -lprotobuf
Cflags: -I${includedir} -DPROTOBUF_USE_DLLS
Conflicts: protobuf-lite
```

`absl` is indeed required in `protobuf.pc`, necessitating its presence in `propagatedBuildInputs`, would review the protobufc update tomorrow.
