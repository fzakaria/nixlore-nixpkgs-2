From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update JAX and fix aarch64-darwin build
Date: Sat, 11 Mar 2023 02:18:54 +0000
Message-ID: <219778.c1464795197@nixpkgs.nixlore.dev>
In-Reply-To: <219778@nixpkgs.nixlore.dev>
References: <219778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219778#issuecomment-1464795197
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit another error in snappy on `aarch64-darwin`:
```
/tmp/nix-build-snappy-1.1.10.drv-0/source/snappy.cc:1293:37: error: comparison of integers of different signs: 'unsigned long' and 'ptrdiff_t' (aka 'long') [-Werror,-Wsign-compare]
             (op + deferred_length) < op_limit_min_slop);
              ~~~~~~~~~~~~~~~~~~~~  ^ ~~~~~~~~~~~~~~~~~
/tmp/nix-build-snappy-1.1.10.drv-0/source/snappy.cc:1293:37: error: comparison of integers of different signs: 'unsigned long' and 'ptrdiff_t' (aka 'long') [-Werror,-Wsign-compare]
             (op + deferred_length) < op_limit_min_slop);
              ~~~~~~~~~~~~~~~~~~~~  ^ ~~~~~~~~~~~~~~~~~
/tmp/nix-build-snappy-1.1.10.drv-0/source/snappy.cc:1405:15: note: in instantiation of function template specialization 'snappy::DecompressBranchless<char *>' requested here
              DecompressBranchless(reinterpret_cast<const uint8_t*>(ip),
              ^
/tmp/nix-build-snappy-1.1.10.drv-0/source/snappy.cc:1600:17: note: in instantiation of function template specialization 'snappy::SnappyDecompressor::DecompressAllTags<snappy::SnappyIOVecWriter>' requested here
  decompressor->DecompressAllTags(writer);
                ^
/tmp/nix-build-snappy-1.1.10.drv-0/source/snappy.cc:1587:10: note: in instantiation of function template specialization 'snappy::InternalUncompressAllTags<snappy::SnappyIOVecWriter>' requested here
  return InternalUncompressAllTags(&decompressor, writer, r->Available(),
         ^
/tmp/nix-build-snappy-1.1.10.drv-0/source/snappy.cc:1936:10: note: in instantiation of function template specialization 'snappy::InternalUncompress<snappy::SnappyIOVecWriter>' requested here
  return InternalUncompress(compressed, &output);
         ^
/tmp/nix-build-snappy-1.1.10.drv-0/source/snappy.cc:1293:37: error: comparison of integers of different signs: 'unsigned long' and 'ptrdiff_t' (aka 'long') [-Werror,-Wsign-compare]
             (op + deferred_length) < op_limit_min_slop);
              ~~~~~~~~~~~~~~~~~~~~  ^ ~~~~~~~~~~~~~~~~~
/tmp/nix-build-snappy-1.1.10.drv-0/source/snappy.cc:1405:15: note: in instantiation of function template specialization 'snappy::DecompressBranchless<unsigned long>' requested here
              DecompressBranchless(reinterpret_cast<const uint8_t*>(ip),
              ^
/tmp/nix-build-snappy-1.1.10.drv-0/source/snappy.cc:1600:17: note: in instantiation of function template specialization 'snappy::SnappyDecompressor::DecompressAllTags<snappy::SnappyDecompressionValidator>' requested here
  decompressor->DecompressAllTags(writer);
                ^
/tmp/nix-build-snappy-1.1.10.drv-0/source/snappy.cc:1587:10: note: in instantiation of function template specialization 'snappy::InternalUncompressAllTags<snappy::SnappyDecompressionValidator>' requested here
  return InternalUncompressAllTags(&decompressor, writer, r->Available(),
         ^
/tmp/nix-build-snappy-1.1.10.drv-0/source/snappy.cc:2101:10: note: in instantiation of function template specialization 'snappy::InternalUncompress<snappy::SnappyDecompressionValidator>' requested here
  return InternalUncompress(&reader, &writer);
         ^
```
