From: "Etjean" <Etjean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.aesara: init at 2.4.0
Date: Fri, 18 Feb 2022 15:08:18 +0000
Message-ID: <160155.c1044673559@nixpkgs.nixlore.dev>
In-Reply-To: <160155@nixpkgs.nixlore.dev>
References: <160155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160155#issuecomment-1044673559
X-GitHub-Login: Etjean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reviews @simeoncarstens & @SuperSandro2000.

Aesara's tests currently fail with `impure path [...] used in link`:
```
============================= test session starts ==============================
platform linux -- Python 3.9.10, pytest-6.2.5, py-1.11.0, pluggy-1.0.0
rootdir: /build/source, configfile: setup.cfg, testpaths: tests/
collected 5269 items / 1 error / 28 skipped / 5240 selected                    

==================================== ERRORS ====================================
______________ ERROR collecting tests/tensor/random/test_basic.py ______________
tests/tensor/random/test_basic.py:662: in <module>
    (at.ones((M_at, M_at + 1)), ()),
aesara/tensor/basic.py:1002: in ones
    return alloc(np.array(1, dtype=dtype), *shape)
aesara/graph/op.py:283: in __call__
    node = self.make_node(*inputs, **kwargs)
aesara/tensor/basic.py:1502: in make_node
    sh, bcast = infer_broadcastable(shape)
aesara/tensor/basic.py:1469: in infer_broadcastable
    folded_shape = optimize_graph(shape_fg, custom_opt=topo_constant_folding).outputs
aesara/graph/opt_utils.py:47: in optimize_graph
    _ = canonicalize_opt.optimize(fgraph)
aesara/graph/opt.py:101: in optimize
    ret = self.apply(fgraph, *args, **kwargs)
aesara/graph/opt.py:289: in apply
    self.failure_callback(e, self, optimizer)
aesara/graph/opt.py:224: in warn
    raise exc
aesara/graph/opt.py:278: in apply
    sub_prof = optimizer.optimize(fgraph)
aesara/graph/opt.py:101: in optimize
    ret = self.apply(fgraph, *args, **kwargs)
aesara/graph/opt.py:2504: in apply
    sub_prof = gopt.apply(fgraph)
aesara/graph/opt.py:2107: in apply
    nb += self.process_node(fgraph, node)
aesara/graph/opt.py:2000: in process_node
    self.failure_callback(
aesara/graph/opt.py:1903: in warn_inplace
    return NavigatorOptimizer.warn(exc, nav, repl_pairs, local_opt, node)
aesara/graph/opt.py:1891: in warn
    raise exc
aesara/graph/opt.py:1997: in process_node
    replacements = lopt.transform(fgraph, node)
aesara/graph/opt.py:1204: in transform
    return self.fn(fgraph, node)
aesara/tensor/basic_opt.py:2951: in constant_folding
    thunk = node.op.make_thunk(node, storage_map, compute_map, no_recycling=[])
aesara/graph/op.py:690: in make_thunk
    return self.make_c_thunk(node, storage_map, compute_map, no_recycling)
aesara/graph/op.py:656: in make_c_thunk
    outputs = cl.make_thunk(
aesara/link/c/basic.py:1204: in make_thunk
    cthunk, module, in_storage, out_storage, error_storage = self.__compile__(
aesara/link/c/basic.py:1139: in __compile__
    thunk, module = self.cthunk_factory(
aesara/link/c/basic.py:1635: in cthunk_factory
    module = get_module_cache().module_from_key(key=key, lnk=self)
aesara/link/c/cmodule.py:1198: in module_from_key
    module = lnk.compile_cmodule(location)
aesara/link/c/basic.py:1544: in compile_cmodule
    module = c_compiler.compile_str(
aesara/link/c/cmodule.py:2553: in compile_str
    raise CompileError(
E   aesara.link.c.exceptions.CompileError: Compilation failed (return status=1):
E   /nix/store/pja9g36cy32z3d51942jqk91a6l2d5nv-gcc-wrapper-10.3.0/bin/g++ -shared -g -O3 -fno-math-errno -Wno-unused-label -Wno-unused-variable -Wno-write-strings -mtune=generic -march=x86-64 -DNPY_NO_DEPRECATED_API=NPY_1_7_API_VERSION -m64 -fPIC -I/nix/store/hzi6fdch87l6hx9yyb6c3c2qbapczpg0-python3.9-numpy-1.21.5/lib/python3.9/site-packages/numpy/core/include -I/nix/store/afi0ysqw20yiiw2gr2d28dx40bc4ddf8-python3-3.9.10/include/python3.9 -I/build/source/aesara/link/c/c_code -L/nix/store/afi0ysqw20yiiw2gr2d28dx40bc4ddf8-python3-3.9.10/lib -fvisibility=hidden -o /homeless-shelter/.aesara/compiledir_Linux-5.4--generic-x86_64-with-glibc2.33--3.9.10-64/tmpl3kgilx3/mfd7e6d3547b91eb16dd42369ba7533d8a8769a2ee66a413b9ed97a60305d8231.so /homeless-shelter/.aesara/compiledir_Linux-5.4--generic-x86_64-with-glibc2.33--3.9.10-64/tmpl3kgilx3/mod.cpp -lpython3.9
E   impure path `/homeless-shelter/.aesara/compiledir_Linux-5.4--generic-x86_64-with-glibc2.33--3.9.10-64/tmpl3kgilx3/mfd7e6d3547b91eb16dd42369ba7533d8a8769a2ee66a413b9ed97a60305d8231.so' used in link
E   collect2: error: ld returned 1 exit status
```
About which the [NixOS wiki](https://nixos.wiki/wiki/Development_environment_with_nix-shell) says the following:

> **Troubleshooting**
>
> When compiling software which links against local files (e.g. when compiling with rust's cargo), you may encounter the following problem:
> ```
> = note: impure path `/[...]' used in link
> ```
> This happens due to a specialty in nix: ld is wrapped in a shell script which refuses to link against files not residing in the nix store, to ensure the purity of builds. Obviously this is not useful when building locally, for example in your home directory. To disable this behavior simply set
> ```
> NIX_ENFORCE_PURITY=0
> ```
> in the nix-shell.

So the tests run fine locally when the purity constraint is released using `NIX_ENFORCE_PURITY=0`, but I'm not sure how to handle it for this PR.
