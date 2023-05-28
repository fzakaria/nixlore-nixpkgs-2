From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-shell crashes on login
Date: Sun, 28 May 2023 17:02:45 +0000
Message-ID: <234265.c1566200284@nixpkgs.nixlore.dev>
In-Reply-To: <234265@nixpkgs.nixlore.dev>
References: <234265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234265#issuecomment-1566200284
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This yielded the following:
```
(gdb) bt full
#0  0x00007f227740d7dc in JS::HeapObjectPostWriteBarrier(JSObject**, JSObject*, JSObject*) ()
   from /nix/store/19v08nmkidbzg1adzpycnd30xbkyhf8c-spidermonkey-102.8.0/lib/libmozjs-102.so
No symbol table info available.
#1  0x00007f2278d51541 in js::BarrierMethods<JSObject*, void>::postWriteBarrier (next=0x0, 
    prev=<optimized out>, vp=0x22b8fb0)
    at /nix/store/kq4468pg4jrwg5vzsvr4kg7bhmknvwfp-spidermonkey-102.8.0-dev/include/mozjs-102/js/RootingAPI.h:795
No locals.
#2  JS::Heap<JSObject*>::postWriteBarrier (next=<optimized out>, 
    prev=@0x22b8fb0: 0x2685adb724c0, this=0x22b8fb0)
    at /nix/store/kq4468pg4jrwg5vzsvr4kg7bhmknvwfp-spidermonkey-102.8.0-dev/include/mozjs-102/js/RootingAPI.h:376
No locals.
#3  JS::Heap<JSObject*>::~Heap (this=0x22b8fb0, __in_chrg=<optimized out>)
    at /nix/store/kq4468pg4jrwg5vzsvr4kg7bhmknvwfp-spidermonkey-102.8.0-dev/include/mozjs-102/js/RootingAPI.h:338
No locals.
#4  mozilla::detail::VectorImpl<JS::Heap<JSObject*>, 0ul, js::SystemAllocPolicy, false>::destroy (aEnd=0x22b9010, aBegin=<optimized out>)
    at /nix/store/kq4468pg4jrwg5vzsvr4kg7bhmknvwfp-spidermonkey-102.8.0-dev/include/mozjs-102/mozilla/Vector.h:65
        p = 0x22b8fb0
#5  mozilla::Vector<JS::Heap<JSObject*>, 0ul, js::SystemAllocPolicy>::~Vector (
    this=0xd932a8, __in_chrg=<optimized out>)
    at /nix/store/kq4468pg4jrwg5vzsvr4kg7bhmknvwfp-spidermonkey-102.8.0-dev/include/mozjs-102/mozilla/Vector.h:901
        g = <optimized out>
#6  JS::GCVector<JS::Heap<JSObject*>, 0ul, js::SystemAllocPolicy>::~GCVector (this=0xd932a8, 
    __in_chrg=<optimized out>)
    at /nix/store/kq4468pg4jrwg5vzsvr4kg7bhmknvwfp-spidermonkey-102.8.0-dev/include/mozjs-102/js/GCVector.h:43
No locals.
#7  GjsContextPrivate::~GjsContextPrivate (this=0xd93230, __in_chrg=<optimized out>)
    at ../gjs/context.cpp:487
        _pp = <optimized out>
        _ptr = <optimized out>
        _pp = <optimized out>
        _ptr = <optimized out>
        _pp = <optimized out>
        _ptr = <optimized out>
#8  0x00007f2278d4ffbf in gjs_context_finalize (object=0xd933b0) at ../gjs/context.cpp:500
        gjs = <optimized out>
#9  0x00007f2278fd0530 in g_object_unref (_object=0xd933b0) at ../gobject/gobject.c:3938
        weak_locations = <optimized out>
        nqueue = 0x2261900
        object = 0xd933b0
--Type <RET> for more, q to quit, c to continue without paging--c
        old_ref = <optimized out>
        __func__ = "g_object_unref"
        retry_atomic_decrement1 = <optimized out>
#10 0x00007f2279228ba9 in _shell_global_destroy_gjs_context (self=<optimized out>)
    at ../src/shell-global.c:750
        _pp = <optimized out>
        _ptr = <optimized out>
#11 0x00000000004039fd in main (argc=<optimized out>, argv=<optimized out>)
    at ../src/main.c:674
        context = 0x8d9ef0
        error = 0x0
        ecode = 0
```
