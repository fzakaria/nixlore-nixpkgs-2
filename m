From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] criterion: 2.3.3 -> 2.4.1
Date: Thu, 11 Aug 2022 17:39:13 +0000
Message-ID: <181821.rc943751155@nixpkgs.nixlore.dev>
In-Reply-To: <181821.rc922875326@nixpkgs.nixlore.dev>
References: <181821@nixpkgs.nixlore.dev> <181821.rc922875326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181821#discussion_r943751155
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/criterion/default.nix b/pkgs/development/libraries/criterion/default.nix
> @@ -1,26 +1,31 @@
> [...]
>  
>    buildInputs = [
>      boxfort.dev
>      dyncall
>      gettext
>      libcsptr
>      nanomsg
> +    nanopbMalloc

I think it is fine. tltr: if malloc is not supported then it will only decode message without pointer therefore won't alloc.

my dive-deep
```
$ git checkout 0.4.6.4
$ git grep -rl PB_ENABLE_MALLOC '*.[ch]'
extra/pb_syshdr.h
pb.h
pb_decode.c
pb_decode.h
tests/alltypes_callback/decode_alltypes_callback.c
tests/alltypes_proto3_callback/decode_alltypes_callback.c
tests/decode_unittests/decode_unittests.c
```
I have ignored test files since not distributed.

extra/pb_syshdr.h:
https://github.com/nanopb/nanopb/blob/afc499f9a410fc9bbf6c9c48cdd8d8b199d49eb4/extra/pb_syshdr.h#L64-L72
only prototype

pb.h:
https://github.com/nanopb/nanopb/blob/afc499f9a410fc9bbf6c9c48cdd8d8b199d49eb4/pb.h#L14 comment
https://github.com/nanopb/nanopb/blob/afc499f9a410fc9bbf6c9c48cdd8d8b199d49eb4/pb.h#L90-L92 prototype
https://github.com/nanopb/nanopb/blob/afc499f9a410fc9bbf6c9c48cdd8d8b199d49eb4/pb.h#L473-L480 prototype

pb_decode.c:
https://github.com/nanopb/nanopb/blob/afc499f9a410fc9bbf6c9c48cdd8d8b199d49eb4/pb_decode.c#L45-L50 prototype
https://github.com/nanopb/nanopb/blob/afc499f9a410fc9bbf6c9c48cdd8d8b199d49eb4/pb_decode.c#L621-L625 fail since no malloc support
other place
The other place is calling release if malloc is supported.

pb_decode.h:
https://github.com/nanopb/nanopb/blob/afc499f9a410fc9bbf6c9c48cdd8d8b199d49eb4/pb_decode.h#L110-L119 prototype

Another reading:
https://github.com/nanopb/nanopb/blob/afc499f9a410fc9bbf6c9c48cdd8d8b199d49eb4/pb.h#L473-L480 prototype their is no pb_alloc because pb_realloc(NULL, size) does the jobs.

It has only one call:
```sh
$ git grep pb_realloc '*.c'
pb_decode.c:    ptr = pb_realloc(ptr, array_size * data_size);
```
in
```C
static bool checkreturn allocate_field(pb_istream_t *stream, void *pData, size_t data_size, size_t array_size)
```
It is called by three functions:
- `decode_pointer_field` for `case PB_HTYPE_ONEOF` (one call) and `case PB_HTYPE_REPEATED` (two calls). In any case it fail if malloc is disabled https://github.com/nanopb/nanopb/blob/afc499f9a410fc9bbf6c9c48cdd8d8b199d49eb4/pb_decode.c#L621-L625
- `pb_dec_bytes` called once and again fail if malloc is disabled https://github.com/nanopb/nanopb/blob/afc499f9a410fc9bbf6c9c48cdd8d8b199d49eb4/pb_decode.c#L1503-L1505
- `pb_dec_string` idem https://github.com/nanopb/nanopb/blob/afc499f9a410fc9bbf6c9c48cdd8d8b199d49eb4/pb_decode.c#L1545-L1547

So the only case where this could go wrong is you feed your app a message that contain this specific data and instead of erroring it will accept and leak memory. This issue has nothing to do with nixpkgs and might need a upstream change.
