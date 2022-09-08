From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] zrythm: 1.0.0-alpha.28.1.3 -> 1.0.0-beta.3.4.1
Date: Thu, 08 Sep 2022 10:28:32 +0000
Message-ID: <190218.c1240527743@nixpkgs.nixlore.dev>
In-Reply-To: <190218@nixpkgs.nixlore.dev>
References: <190218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190218#issuecomment-1240527743
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, mismatching function signatures and symbol clashes explain why this happens lol...

```
[1/11] Compiling C object libsord-0.so.0.16.13.p/src_sord.c.o
FAILED: libsord-0.so.0.16.13.p/src_sord.c.o 
gcc -Ilibsord-0.so.0.16.13.p -I. -I.. -I../include -I../src -I/nix/store/fzw65wi6rx7vmq97n9dk17w3a5d8ngnc-serd-0.30.10/include/serd-0 -I/nix/store/hhnykv9sawn4g6kwi658ypwg24z8xs2b-zix-unstable-2022-09-08-dev/include/zix-0 -fvisibility=hid>
../src/sord.c: In function 'sord_node_hash':
../src/sord.c:156:26: warning: implicit declaration of function 'zix_digest_start' [-Wimplicit-function-declaration]
  156 |   uint32_t        hash = zix_digest_start();
      |                          ^~~~~~~~~~~~~~~~
../src/sord.c:157:10: warning: implicit declaration of function 'zix_digest_add' [-Wimplicit-function-declaration]
  157 |   hash = zix_digest_add(hash, node->node.buf, node->node.n_bytes);
      |          ^~~~~~~~~~~~~~
../src/sord.c: In function 'sord_world_new':
../src/sord.c:204:18: warning: passing argument 1 of 'zix_hash_new' from incompatible pointer type [-Wincompatible-pointer-types]
  204 |     zix_hash_new(sord_node_hash, sord_node_hash_equal, sizeof(SordNode));
      |                  ^~~~~~~~~~~~~~
      |                  |
      |                  uint32_t (*)(const void *) {aka unsigned int (*)(const void *)}
In file included from ../src/sord.c:12:
/nix/store/hhnykv9sawn4g6kwi658ypwg24z8xs2b-zix-unstable-2022-09-08-dev/include/zix-0/zix/hash.h:124:42: note: expected 'ZixAllocator *' {aka 'struct ZixAllocatorImpl *'} but argument is of type 'uint32_t (*)(const void *)' {aka 'unsigned>
  124 | zix_hash_new(ZixAllocator* ZIX_NULLABLE  allocator,
      |              ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~
../src/sord.c:204:34: warning: passing argument 2 of 'zix_hash_new' from incompatible pointer type [-Wincompatible-pointer-types]
  204 |     zix_hash_new(sord_node_hash, sord_node_hash_equal, sizeof(SordNode));
      |                                  ^~~~~~~~~~~~~~~~~~~~
      |                                  |
      |                                  _Bool (*)(const void *, const void *)
In file included from ../src/sord.c:12:
/nix/store/hhnykv9sawn4g6kwi658ypwg24z8xs2b-zix-unstable-2022-09-08-dev/include/zix-0/zix/hash.h:125:42: note: expected 'ZixKeyFunc' {aka 'const void * (*)(const void *)'} but argument is of type '_Bool (*)(const void *, const void *)'
  125 |              ZixKeyFunc ZIX_NONNULL      key_func,
      |              ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~
../src/sord.c:204:56: warning: passing argument 3 of 'zix_hash_new' makes pointer from integer without a cast [-Wint-conversion]
  204 |     zix_hash_new(sord_node_hash, sord_node_hash_equal, sizeof(SordNode));
      |                                                        ^~~~~~~~~~~~~~~~
      |                                                        |
      |                                                        long unsigned int
In file included from ../src/sord.c:12:
/nix/store/hhnykv9sawn4g6kwi658ypwg24z8xs2b-zix-unstable-2022-09-08-dev/include/zix-0/zix/hash.h:126:42: note: expected 'ZixHashFunc' {aka 'long unsigned int (*)(const void *)'} but argument is of type 'long unsigned int'
  126 |              ZixHashFunc ZIX_NONNULL     hash_func,
      |              ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~
../src/sord.c:204:5: error: too few arguments to function 'zix_hash_new'
  204 |     zix_hash_new(sord_node_hash, sord_node_hash_equal, sizeof(SordNode));
      |     ^~~~~~~~~~~~
In file included from ../src/sord.c:12:
/nix/store/hhnykv9sawn4g6kwi658ypwg24z8xs2b-zix-unstable-2022-09-08-dev/include/zix-0/zix/hash.h:124:1: note: declared here
  124 | zix_hash_new(ZixAllocator* ZIX_NULLABLE  allocator,
      | ^~~~~~~~~~~~
../src/sord.c: In function 'sord_world_free':
../src/sord.c:222:3: warning: implicit declaration of function 'zix_hash_foreach'; did you mean 'zix_hash_free'? [-Wimplicit-function-declaration]
  222 |   zix_hash_foreach(world->nodes, free_node_entry, world);
      |   ^~~~~~~~~~~~~~~~
      |   zix_hash_free
../src/sord.c: In function 'sord_iter_forward':
../src/sord.c:350:38: error: incompatible type for argument 1 of 'zix_btree_iter_is_end'
  350 |     return zix_btree_iter_is_end(iter->cur);
      |                                  ~~~~^~~~~
      |                                      |
      |                                      ZixBTreeIter *
In file included from ../src/sord.c:10:
/nix/store/hhnykv9sawn4g6kwi658ypwg24z8xs2b-zix-unstable-2022-09-08-dev/include/zix-0/zix/btree.h:189:42: note: expected 'ZixBTreeIter' but argument is of type 'ZixBTreeIter *'
  189 | zix_btree_iter_is_end(const ZixBTreeIter i)
      |                       ~~~~~~~~~~~~~~~~~~~^
../src/sord.c:353:58: error: incompatible type for argument 1 of 'zix_btree_get'
  353 |   SordNode**     key     = (SordNode**)zix_btree_get(iter->cur);
      |                                                      ~~~~^~~~~
      |                                                          |
      |                                                          ZixBTreeIter *
```
