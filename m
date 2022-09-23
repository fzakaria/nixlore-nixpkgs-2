From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Fri, 23 Sep 2022 21:51:54 +0000
Message-ID: <192548.c1256711388@nixpkgs.nixlore.dev>
In-Reply-To: <192548@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#issuecomment-1256711388
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should also point out that there are only two callsites for the function `capture_stdout` function I mentioned above:

```python3
cdef str gap_element_repr(Obj obj):
    cdef Obj func = GAP_ValueGlobalVariable("ViewObj")
    return capture_stdout(func, obj)


cdef str gap_element_str(Obj obj):
    cdef Obj func = GAP_ValueGlobalVariable("Print")
    return capture_stdout(func, obj)
```

I wonder if calling `GAP_ValueGlobalVariable` without doing the `GAP_Enter`/`GAP_Leave` dance can cause GC problems.

Edit: Although it's hard to be 100% sure due to the non-deterministic nature of GC bugs, looks like that's really the problem! ofBorg ran the tests twice without crashing, while previously it crashed every time.
