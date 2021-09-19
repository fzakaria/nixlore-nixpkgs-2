From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tremor-rs: 0.11.5 -> 0.11.6
Date: Sun, 19 Sep 2021 15:54:11 +0000
Message-ID: <138541.c922495519@nixpkgs.nixlore.dev>
In-Reply-To: <138541@nixpkgs.nixlore.dev>
References: <138541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138541#issuecomment-922495519
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backtrace on a non-AVX2 processor for those interested:
```
 ► f 0     55555755498e linked_hash_map::LinkedHashMap<K,V,S>::insert+78
   f 1     555557551fa6 yaml_rust::yaml::YamlLoader::insert_new_node+1014
   f 2     55555755179f
   f 3     555557546c28 yaml_rust::parser::Parser<T>::load_node+312
   f 4     555557546f27 yaml_rust::parser::Parser<T>::load_node+1079
   f 5     55555754673e yaml_rust::parser::Parser<T>::load+1518
   f 6     555557552140 yaml_rust::yaml::YamlLoader::load_from_str+160
   f 7     55555655ec37 tremor::main+55
   f 8     55555660bd23 std::sys_common::backtrace::__rust_begin_short_backtrace+3
   f 9     55555660c3e5 _ZN3std2rt10lang_start28_$u7b$$u7b$closure$u7d$$u7d$17h6b3754768d1586d4E.llvm.14889178757154111219+21
   f 10     55555638d417 std::rt::lang_start_internal+135
```
where it attempts to use `vpermq` among other instructions.

Edit: opened https://github.com/tremor-rs/tremor-runtime/issues/1221

Update: apparently it's known/deliberate and if we want otherwise we should patch out the avx2 build flag.
