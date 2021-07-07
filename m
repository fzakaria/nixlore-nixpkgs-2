From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mysql 8.0.22 -> 8.0.25
Date: Wed, 07 Jul 2021 15:51:46 +0000
Message-ID: <129551.c875720381@nixpkgs.nixlore.dev>
In-Reply-To: <129551@nixpkgs.nixlore.dev>
References: <129551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129551#issuecomment-875720381
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have started to work on this but the derivation build fails.
```
[ 95%] Building CXX object storage/innobase/CMakeFiles/innobase.dir/fts/fts0plugin.cc.o
[ 95%] Building CXX object storage/innobase/CMakeFiles/innobase.dir/handler/ha_innodb.cc.o
[ 95%] Building CXX object storage/innobase/CMakeFiles/innobase.dir/handler/ha_innopart.cc.o
[ 95%] Building CXX object storage/innobase/CMakeFiles/innobase.dir/handler/handler0alter.cc.o
[ 95%] Building CXX object storage/innobase/CMakeFiles/innobase.dir/handler/i_s.cc.o
In file included from /build/mysql-8.0.25/sql/immutable_string.h:49,
                 from /build/mysql-8.0.25/sql/hash_join_buffer.h:72,
                 from /build/mysql-8.0.25/sql/composite_iterators.h:53,
                 from /build/mysql-8.0.25/sql/sql_lex.h:63,
                 from /build/mysql-8.0.25/sql/thd_raii.h:39,
                 from /build/mysql-8.0.25/storage/innobase/fsp/fsp0fsp.cc:73:
/nix/store/lrrwa3q23c6v8b6lw4d253y3bjv7g21m-protobuf-3.7.1/include/google/protobuf/io/coded_stream.h: In function 'const char* google::protobuf::io::VarintParse(const char*, T*)':
/nix/store/lrrwa3q23c6v8b6lw4d253y3bjv7g21m-protobuf-3.7.1/include/google/protobuf/io/coded_stream.h:177:12: error: expected unqualified-id before '=' token
  177 |     T byte = static_cast<uint8>(p[i]);
      |            ^
In file included from /build/mysql-8.0.25/storage/innobase/include/fsp0fsp.h:36,
                 from /build/mysql-8.0.25/storage/innobase/fsp/fsp0fsp.cc:33:
/build/mysql-8.0.25/storage/innobase/include/univ.i:387:14: error: expected primary-expression before 'unsigned'
  387 | #define byte unsigned char
      |              ^~~~~~~~
In file included from /build/mysql-8.0.25/sql/immutable_string.h:49,
                 from /build/mysql-8.0.25/sql/hash_join_buffer.h:72,
                 from /build/mysql-8.0.25/sql/composite_iterators.h:53,
                 from /build/mysql-8.0.25/sql/sql_lex.h:63,
                 from /build/mysql-8.0.25/sql/thd_raii.h:39,
                 from /build/mysql-8.0.25/storage/innobase/fsp/fsp0fsp.cc:73:
/nix/store/lrrwa3q23c6v8b6lw4d253y3bjv7g21m-protobuf-3.7.1/include/google/protobuf/io/coded_stream.h:178:11: error: expected ';' before 'unsigned'
  178 |     res += byte << (i * 7);
      |           ^
      |           ;
In file included from /nix/store/lrrwa3q23c6v8b6lw4d253y3bjv7g21m-protobuf-3.7.1/include/google/protobuf/io/coded_stream.h:140,
                 from /build/mysql-8.0.25/sql/immutable_string.h:49,
                 from /build/mysql-8.0.25/sql/hash_join_buffer.h:72,
                 from /build/mysql-8.0.25/sql/composite_iterators.h:53,
                 from /build/mysql-8.0.25/sql/sql_lex.h:63,
                 from /build/mysql-8.0.25/sql/thd_raii.h:39,
                 from /build/mysql-8.0.25/storage/innobase/fsp/fsp0fsp.cc:73:
/build/mysql-8.0.25/storage/innobase/include/univ.i:387:14: error: expected primary-expression before 'unsigned'
  387 | #define byte unsigned char
      |              ^~~~~~~~
/build/mysql-8.0.25/storage/innobase/include/univ.i:387:14: error: expected ')' before 'unsigned'
/nix/store/lrrwa3q23c6v8b6lw4d253y3bjv7g21m-protobuf-3.7.1/include/google/protobuf/io/coded_stream.h:180:9: note: to match this '('
  180 |     if (PROTOBUF_PREDICT_TRUE(byte < 128)) {
      |         ^~~~~~~~~~~~~~~~~~~~~
In file included from /build/mysql-8.0.25/sql/immutable_string.h:49,
                 from /build/mysql-8.0.25/sql/hash_join_buffer.h:72,
                 from /build/mysql-8.0.25/sql/composite_iterators.h:53,
                 from /build/mysql-8.0.25/sql/sql_lex.h:63,
                 from /build/mysql-8.0.25/sql/thd_raii.h:39,
                 from /build/mysql-8.0.25/storage/innobase/fsp/fsp0fsp.cc:73:
/nix/store/lrrwa3q23c6v8b6lw4d253y3bjv7g21m-protobuf-3.7.1/include/google/protobuf/io/coded_stream.h:184:31: error: expected ')' before ';' token
  184 |     extra += 128ull << (i * 7);
      |                               ^
      |                               )
In file included from /nix/store/lrrwa3q23c6v8b6lw4d253y3bjv7g21m-protobuf-3.7.1/include/google/protobuf/io/coded_stream.h:140,
                 from /build/mysql-8.0.25/sql/immutable_string.h:49,
                 from /build/mysql-8.0.25/sql/hash_join_buffer.h:72,
                 from /build/mysql-8.0.25/sql/composite_iterators.h:53,
                 from /build/mysql-8.0.25/sql/sql_lex.h:63,
                 from /build/mysql-8.0.25/sql/thd_raii.h:39,
                 from /build/mysql-8.0.25/storage/innobase/fsp/fsp0fsp.cc:73:
/nix/store/lrrwa3q23c6v8b6lw4d253y3bjv7g21m-protobuf-3.7.1/include/google/protobuf/io/coded_stream.h:180:9: note: to match this '('
  180 |     if (PROTOBUF_PREDICT_TRUE(byte < 128)) {
      |         ^~~~~~~~~~~~~~~~~~~~~
In file included from /build/mysql-8.0.25/sql/immutable_string.h:49,
                 from /build/mysql-8.0.25/sql/hash_join_buffer.h:72,
                 from /build/mysql-8.0.25/sql/composite_iterators.h:53,
                 from /build/mysql-8.0.25/sql/sql_lex.h:63,
                 from /build/mysql-8.0.25/sql/thd_raii.h:39,
                 from /build/mysql-8.0.25/storage/innobase/fsp/fsp0fsp.cc:73:
/nix/store/lrrwa3q23c6v8b6lw4d253y3bjv7g21m-protobuf-3.7.1/include/google/protobuf/io/coded_stream.h:184:31: error: expected ')' before ';' token
  184 |     extra += 128ull << (i * 7);
      |                               ^
      |                               )
/nix/store/lrrwa3q23c6v8b6lw4d253y3bjv7g21m-protobuf-3.7.1/include/google/protobuf/io/coded_stream.h:180:8: note: to match this '('
  180 |     if (PROTOBUF_PREDICT_TRUE(byte < 128)) {
      |        ^
/nix/store/lrrwa3q23c6v8b6lw4d253y3bjv7g21m-protobuf-3.7.1/include/google/protobuf/io/coded_stream.h: In function 'const char* google::protobuf::io::ReadSize(const char*, google::protobuf::int32*)':
/nix/store/lrrwa3q23c6v8b6lw4d253y3bjv7g21m-protobuf-3.7.1/include/google/protobuf/io/coded_stream.h:201:17: error: expected unqualified-id before '=' token
  201 |     uint32 byte = static_cast<uint8>(p[i]);
      |                 ^
In file included from /build/mysql-8.0.25/storage/innobase/include/fsp0fsp.h:36,
                 from /build/mysql-8.0.25/storage/innobase/fsp/fsp0fsp.cc:33:
/build/mysql-8.0.25/storage/innobase/include/univ.i:387:14: error: expected primary-expression before 'unsigned'
  387 | #define byte unsigned char
      |              ^~~~~~~~
In file included from /nix/store/lrrwa3q23c6v8b6lw4d253y3bjv7g21m-protobuf-3.7.1/include/google/protobuf/io/coded_stream.h:140,
                 from /build/mysql-8.0.25/sql/immutable_string.h:49,
                 from /build/mysql-8.0.25/sql/hash_join_buffer.h:72,
                 from /build/mysql-8.0.25/sql/composite_iterators.h:53,
                 from /build/mysql-8.0.25/sql/sql_lex.h:63,
                 from /build/mysql-8.0.25/sql/thd_raii.h:39,
                 from /build/mysql-8.0.25/storage/innobase/fsp/fsp0fsp.cc:73:
/build/mysql-8.0.25/storage/innobase/include/univ.i:387:14: error: expected primary-expression before 'unsigned'
  387 | #define byte unsigned char
      |              ^~~~~~~~
/build/mysql-8.0.25/storage/innobase/include/univ.i:387:14: error: expected ')' before 'unsigned'
/nix/store/lrrwa3q23c6v8b6lw4d253y3bjv7g21m-protobuf-3.7.1/include/google/protobuf/io/coded_stream.h:204:9: note: to match this '('
  204 |     if (PROTOBUF_PREDICT_TRUE(byte < 128)) {
      |         ^~~~~~~~~~~~~~~~~~~~~
In file included from /build/mysql-8.0.25/sql/immutable_string.h:49,
                 from /build/mysql-8.0.25/sql/hash_join_buffer.h:72,
                 from /build/mysql-8.0.25/sql/composite_iterators.h:53,
                 from /build/mysql-8.0.25/sql/sql_lex.h:63,
                 from /build/mysql-8.0.25/sql/thd_raii.h:39,
                 from /build/mysql-8.0.25/storage/innobase/fsp/fsp0fsp.cc:73:
/nix/store/lrrwa3q23c6v8b6lw4d253y3bjv7g21m-protobuf-3.7.1/include/google/protobuf/io/coded_stream.h:208:31: error: expected ')' before ';' token
  208 |     extra += 128ull << (i * 7);
      |                               ^
      |                               )
In file included from /nix/store/lrrwa3q23c6v8b6lw4d253y3bjv7g21m-protobuf-3.7.1/include/google/protobuf/io/coded_stream.h:140,
                 from /build/mysql-8.0.25/sql/immutable_string.h:49,
                 from /build/mysql-8.0.25/sql/hash_join_buffer.h:72,
                 from /build/mysql-8.0.25/sql/composite_iterators.h:53,
                 from /build/mysql-8.0.25/sql/sql_lex.h:63,
                 from /build/mysql-8.0.25/sql/thd_raii.h:39,
                 from /build/mysql-8.0.25/storage/innobase/fsp/fsp0fsp.cc:73:
/nix/store/lrrwa3q23c6v8b6lw4d253y3bjv7g21m-protobuf-3.7.1/include/google/protobuf/io/coded_stream.h:204:9: note: to match this '('
  204 |     if (PROTOBUF_PREDICT_TRUE(byte < 128)) {
      |         ^~~~~~~~~~~~~~~~~~~~~
In file included from /build/mysql-8.0.25/sql/immutable_string.h:49,
                 from /build/mysql-8.0.25/sql/hash_join_buffer.h:72,
                 from /build/mysql-8.0.25/sql/composite_iterators.h:53,
                 from /build/mysql-8.0.25/sql/sql_lex.h:63,
                 from /build/mysql-8.0.25/sql/thd_raii.h:39,
                 from /build/mysql-8.0.25/storage/innobase/fsp/fsp0fsp.cc:73:
/nix/store/lrrwa3q23c6v8b6lw4d253y3bjv7g21m-protobuf-3.7.1/include/google/protobuf/io/coded_stream.h:208:31: error: expected ')' before ';' token
  208 |     extra += 128ull << (i * 7);
      |                               ^
      |                               )
/nix/store/lrrwa3q23c6v8b6lw4d253y3bjv7g21m-protobuf-3.7.1/include/google/protobuf/io/coded_stream.h:204:8: note: to match this '('
  204 |     if (PROTOBUF_PREDICT_TRUE(byte < 128)) {
      |        ^
/nix/store/lrrwa3q23c6v8b6lw4d253y3bjv7g21m-protobuf-3.7.1/include/google/protobuf/io/coded_stream.h:210:15: error: expected unqualified-id before '=' token
  210 |   uint32 byte = static_cast<uint8>(p[4]);
      |               ^
/nix/store/lrrwa3q23c6v8b6lw4d253y3bjv7g21m-protobuf-3.7.1/include/google/protobuf/io/coded_stream.h:212:12: error: expected unqualified-id before '>=' token
  212 |   if (byte >= 8) return nullptr;
      |            ^~
In file included from /build/mysql-8.0.25/storage/innobase/include/fsp0fsp.h:36,
                 from /build/mysql-8.0.25/storage/innobase/fsp/fsp0fsp.cc:33:
/build/mysql-8.0.25/storage/innobase/include/univ.i:387:14: error: expected primary-expression before 'unsigned'
  387 | #define byte unsigned char
      |              ^~~~~~~~
```
My commit is here: https://github.com/peperunas/nixpkgs/commit/f6d3da9061a54576436906e201fa336f1fdda716

Any ideas?
