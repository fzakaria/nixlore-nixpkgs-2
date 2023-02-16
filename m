From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages_12: 12.0.0 -> 12.0.1
Date: Thu, 16 Feb 2023 22:20:00 +0000
Message-ID: <215229.c1433792892@nixpkgs.nixlore.dev>
In-Reply-To: <215229@nixpkgs.nixlore.dev>
References: <215229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215229#issuecomment-1433792892
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python310Packages.elegy` fails due to an unrelated error in the test suite of dependency `python310Packages.treex`.
```bash
[connorbaker@fedora ~]$ nix build nixpkgs/master#python310Packages.elegy --cores 1 -j 1 -L
...
python3.10-treex> Executing pytestCheckPhase
python3.10-treex> ============================= test session starts ==============================
python3.10-treex> platform linux -- Python 3.10.9, pytest-7.2.0, pluggy-1.0.0
python3.10-treex> rootdir: /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source
python3.10-treex> plugins: hypothesis-6.61.0
python3.10-treex> collected 150 items                                                            
python3.10-treex> tests/test_optimizer.py ..                                               [  1%]
python3.10-treex> tests/test_rng_seq.py ..                                                 [  2%]
python3.10-treex> tests/test_treex.py .....F.....FF...........................             [ 29%]
python3.10-treex> tests/losses/cosine_similarity_test.py ...                               [ 31%]
python3.10-treex> tests/losses/crossentropy_test.py .                                      [ 32%]
python3.10-treex> tests/losses/huber_test.py ...                                           [ 34%]
python3.10-treex> tests/losses/loss_test.py ..                                             [ 35%]
python3.10-treex> tests/losses/mean_absolute_error_test.py ..                              [ 36%]
python3.10-treex> tests/losses/mean_absolute_percentage_error_test.py ..                   [ 38%]
python3.10-treex> tests/losses/mean_squared_error_test.py ..                               [ 39%]
python3.10-treex> tests/losses/mean_squared_logarithmic_error_test.py ...                  [ 41%]
python3.10-treex> tests/metrics/test_accuracy.py ..                                        [ 42%]
python3.10-treex> tests/metrics/test_loss_and_logs.py ..                                   [ 44%]
python3.10-treex> tests/metrics/test_losses.py ....                                        [ 46%]
python3.10-treex> tests/metrics/test_mean_absolute_error.py .....                          [ 50%]
python3.10-treex> tests/metrics/test_mean_square_error.py .....                            [ 53%]
python3.10-treex> tests/metrics/test_metric.py ....                                        [ 56%]
python3.10-treex> tests/metrics/test_metrics.py ....                                       [ 58%]
python3.10-treex> tests/nn/test_conv.py ..........                                         [ 65%]
python3.10-treex> tests/nn/test_dropout.py ......                                          [ 69%]
python3.10-treex> tests/nn/test_embed.py .....                                             [ 72%]
python3.10-treex> tests/nn/test_flax_module.py ...                                         [ 74%]
python3.10-treex> tests/nn/test_linear.py .......                                          [ 79%]
python3.10-treex> tests/nn/test_mlp.py ..                                                  [ 80%]
python3.10-treex> tests/nn/test_norm.py ....................                               [ 94%]
python3.10-treex> tests/nn/test_recurrent.py .......                                       [ 98%]
python3.10-treex> tests/nn/test_sequential.py ..                                           [100%]
python3.10-treex> =================================== FAILURES ===================================
python3.10-treex> ____________________________ TestTreex.test_is_tree ____________________________
python3.10-treex> self = <test_treex.TestTreex object at 0x7ffddfe4d750>
python3.10-treex>     def test_is_tree(self):
python3.10-treex>         mlp = MLP(2, 3, 5)
python3.10-treex>         @jax.jit
python3.10-treex>         def idfn(x):
python3.10-treex>             return x
python3.10-treex>         assert not isinstance(mlp.linear1.w, jnp.DeviceArray)
python3.10-treex>         assert not isinstance(mlp.linear1.b, jnp.DeviceArray)
python3.10-treex>         assert not isinstance(mlp.linear1.n, jnp.DeviceArray)
python3.10-treex>         assert not isinstance(mlp.linear2.w, jnp.DeviceArray)
python3.10-treex>         assert not isinstance(mlp.linear2.b, jnp.DeviceArray)
python3.10-treex>         assert not isinstance(mlp.linear1.n, jnp.DeviceArray)
python3.10-treex>         mlp = idfn(mlp)
python3.10-treex> >       assert isinstance(mlp.linear1.w, jnp.DeviceArray)
python3.10-treex> E       assert False
python3.10-treex> E        +  where False = isinstance(Array([[0.11763399, 0.90304446, 0.6951432 ],\n       [0.8850366 , 0.554873  , 0.00401835]], dtype=float32), <class 'jaxlib.xla_extension.DeviceArrayBase'>)
python3.10-treex> E        +    where Array([[0.11763399, 0.90304446, 0.6951432 ],\n       [0.8850366 , 0.554873  , 0.00401835]], dtype=float32) = Linear {\n    b: jax.ArrayImpl((3,), float32),      Parameter\n    din: 2,                               int\n    dout: 3...32),          State\n    name: "linear1",                      str\n    w: jax.ArrayImpl((2, 3), float32),    Parameter\n}.w
python3.10-treex> E        +      where Linear {\n    b: jax.ArrayImpl((3,), float32),      Parameter\n    din: 2,                               int\n    dout: 3...32),          State\n    name: "linear1",                      str\n    w: jax.ArrayImpl((2, 3), float32),    Parameter\n} = MLP {\n    din: 2,                                   int\n    dmid: 3,                                  int\n    dout: 5,... str\n        w: jax.ArrayImpl((3, 5), float32),    Parameter\n    },\n    name: "mlp",                              str\n}.linear1
python3.10-treex> E        +    and   <class 'jaxlib.xla_extension.DeviceArrayBase'> = jnp.DeviceArray
python3.10-treex> tests/test_treex.py:116: AssertionError
python3.10-treex> _____________________________ TestTreex.test_list ______________________________
python3.10-treex> self = <test_treex.TestTreex object at 0x7ffddfe4dae0>
python3.10-treex>     def test_list(self):
python3.10-treex>         class LinearList(tx.Module):
python3.10-treex>             params: tp.List[np.ndarray] = tx.Parameter.node()
python3.10-treex>             def __init__(self, din, dout, name="linear"):
python3.10-treex>                 self.din = din
python3.10-treex>                 self.dout = dout
python3.10-treex>                 self.params = [
python3.10-treex>                     np.random.uniform(size=(din, dout)),
python3.10-treex>                     np.random.uniform(size=(dout,)),
python3.10-treex>                 ]
python3.10-treex>                 self.name = name
python3.10-treex>         linear = LinearList(2, 3, name="mlp")
python3.10-treex>         @jax.jit
python3.10-treex>         def idfn(x):
python3.10-treex>             return x
python3.10-treex>         assert not isinstance(linear.params[0], jnp.DeviceArray)
python3.10-treex>         assert not isinstance(linear.params[1], jnp.DeviceArray)
python3.10-treex>         linear = idfn(linear)
python3.10-treex> >       assert isinstance(linear.params[0], jnp.DeviceArray)
python3.10-treex> E       AssertionError: assert False
python3.10-treex> E        +  where False = isinstance(Array([[0.00982457, 0.4286033 , 0.1121355 ],\n       [0.4537867 , 0.04986208, 0.22139844]], dtype=float32), <class 'jaxlib.xla_extension.DeviceArrayBase'>)
python3.10-treex> E        +    where <class 'jaxlib.xla_extension.DeviceArrayBase'> = jnp.DeviceArray
python3.10-treex> tests/test_treex.py:235: AssertionError
python3.10-treex> ___________________________ TestTreex.test_treelist ____________________________
python3.10-treex> self = <test_treex.TestTreex object at 0x7ffddfe4d600>
python3.10-treex>     def test_treelist(self):
python3.10-treex>         class MLP(tx.Module):
python3.10-treex>             linears: tp.List[Linear]
python3.10-treex>             def __init__(self, din, dmid, dout, name="mlp"):
python3.10-treex>                 self.linears = [
python3.10-treex>                     Linear(din, dmid, name="linear1"),
python3.10-treex>                     Linear(dmid, dout, name="linear2"),
python3.10-treex>                 ]
python3.10-treex>         mlp = MLP(2, 3, 5)
python3.10-treex>         @jax.jit
python3.10-treex>         def idfn(x):
python3.10-treex>             return x
python3.10-treex>         assert not isinstance(mlp.linears[0].w, jnp.DeviceArray)
python3.10-treex>         assert not isinstance(mlp.linears[0].b, jnp.DeviceArray)
python3.10-treex>         assert not isinstance(mlp.linears[0].n, jnp.DeviceArray)
python3.10-treex>         assert not isinstance(mlp.linears[1].w, jnp.DeviceArray)
python3.10-treex>         assert not isinstance(mlp.linears[1].b, jnp.DeviceArray)
python3.10-treex>         assert not isinstance(mlp.linears[1].n, jnp.DeviceArray)
python3.10-treex>         mlp = idfn(mlp)
python3.10-treex> >       assert isinstance(mlp.linears[0].w, jnp.DeviceArray)
python3.10-treex> E       assert False
python3.10-treex> E        +  where False = isinstance(Array([[0.20045704, 0.9409938 , 0.80153227],\n       [0.04653431, 0.14996895, 0.16462907]], dtype=float32), <class 'jaxlib.xla_extension.DeviceArrayBase'>)
python3.10-treex> E        +    where Array([[0.20045704, 0.9409938 , 0.80153227],\n       [0.04653431, 0.14996895, 0.16462907]], dtype=float32) = Linear {\n    b: jax.ArrayImpl((3,), float32),      Parameter\n    din: 2,                               int\n    dout: 3...32),          State\n    name: "linear1",                      str\n    w: jax.ArrayImpl((2, 3), float32),    Parameter\n}.w
python3.10-treex> E        +    and   <class 'jaxlib.xla_extension.DeviceArrayBase'> = jnp.DeviceArray
python3.10-treex> tests/test_treex.py:265: AssertionError
python3.10-treex> =============================== warnings summary ===============================
python3.10-treex> treex/metrics/mean_absolute_error.py:31
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/treex/metrics/mean_absolute_error.py:31: DeprecationWarning: invalid escape sequence '\s'
python3.10-treex>     """
python3.10-treex> treex/metrics/mean_square_error.py:31
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/treex/metrics/mean_square_error.py:31: DeprecationWarning: invalid escape sequence '\s'
python3.10-treex>     """
python3.10-treex> ../../../../nix/store/apx41ng1f596261dwm1pms6m5a4sc1hs-python3.10-tensorflow-2.11.0/lib/python3.10/site-packages/tensorflow/__init__.py:29
python3.10-treex>   /nix/store/apx41ng1f596261dwm1pms6m5a4sc1hs-python3.10-tensorflow-2.11.0/lib/python3.10/site-packages/tensorflow/__init__.py:29: DeprecationWarning: The distutils package is deprecated and slated for removal in Python 3.12. Use setuptools or check PEP 632 for potential alternatives
python3.10-treex>     import distutils as _distutils
python3.10-treex> tests/test_optimizer.py::TestOptreex::test_apply_updates
python3.10-treex> tests/test_optimizer.py::TestOptreex::test_return_updates
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/treex/optimizer.py:79: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     params = jax.tree_leaves(params)
python3.10-treex> tests/test_optimizer.py::TestOptreex::test_apply_updates
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/test_optimizer.py:24: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     jax.tree_leaves(jax.tree_map(lambda x: jnp.mean(x**2), linear)), 0.0
python3.10-treex> tests/test_optimizer.py::TestOptreex::test_apply_updates
python3.10-treex> tests/test_optimizer.py::TestOptreex::test_return_updates
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/treex/optimizer.py:110: FutureWarning: jax.tree_flatten is deprecated, and will be removed in a future release. Use jax.tree_util.tree_flatten instead.
python3.10-treex>     opt_grads, treedef = jax.tree_flatten(grads)
python3.10-treex> tests/test_optimizer.py::TestOptreex::test_apply_updates
python3.10-treex> tests/test_optimizer.py::TestOptreex::test_return_updates
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/treex/optimizer.py:111: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     opt_params = jax.tree_leaves(params)
python3.10-treex> tests/test_optimizer.py::TestOptreex::test_apply_updates
python3.10-treex> tests/test_optimizer.py::TestOptreex::test_return_updates
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/treex/optimizer.py:135: FutureWarning: jax.tree_unflatten is deprecated, and will be removed in a future release. Use jax.tree_util.tree_unflatten instead.
python3.10-treex>     return jax.tree_unflatten(treedef, output)
python3.10-treex> tests/test_optimizer.py::TestOptreex::test_apply_updates
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/test_optimizer.py:37: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     )
python3.10-treex> tests/test_optimizer.py::TestOptreex::test_apply_updates
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/test_optimizer.py:43: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     )
python3.10-treex> tests/test_optimizer.py::TestOptreex::test_return_updates
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/test_optimizer.py:58: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     jax.tree_leaves(jax.tree_map(lambda x: jnp.mean(x**2), linear)), 0.0
python3.10-treex> tests/test_optimizer.py::TestOptreex::test_return_updates
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/test_optimizer.py:70: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     )
python3.10-treex> tests/test_optimizer.py::TestOptreex::test_return_updates
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/test_optimizer.py:76: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     )
python3.10-treex> tests/test_treex.py::TestTreex::test_flatten_nothing
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/test_treex.py:68: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     assert jax.tree_leaves(x) == [1, 2, 3]
python3.10-treex> tests/test_treex.py::TestTreex::test_flatten_nothing
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/test_treex.py:70: FutureWarning: jax.tree_flatten is deprecated, and will be removed in a future release. Use jax.tree_util.tree_flatten instead.
python3.10-treex>     flat_with_nothing = jax.tree_flatten(x, lambda x: isinstance(x, tx.Nothing))[0]
python3.10-treex> tests/test_treex.py::TestTreex::test_flatten
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/test_treex.py:78: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(mlp)
python3.10-treex> tests/test_treex.py::TestTreex::test_flatten_slice
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/test_treex.py:86: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(mlp)
python3.10-treex> tests/test_treex.py::TestTreex::test_flatten_slice_merging
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/test_treex.py:94: FutureWarning: jax.tree_flatten is deprecated, and will be removed in a future release. Use jax.tree_util.tree_flatten instead.
python3.10-treex>     flat = jax.tree_flatten(mlp, lambda x: isinstance(x, tx.Nothing))[0]
python3.10-treex> tests/test_treex.py::TestTreex::test_is_tree
python3.10-treex> tests/test_treex.py::TestTreex::test_treelist
python3.10-treex> tests/test_treex.py::TestTreex::test_repr
python3.10-treex> tests/test_treex.py::TestTreex::test_tabulate
python3.10-treex>   /nix/store/nv9a929c9yvqbp8i040fal36202gzfhw-python3.10-treeo-0.0.11/lib/python3.10/site-packages/treeo/api.py:226: FutureWarning: jax.tree_flatten is deprecated, and will be removed in a future release. Use jax.tree_util.tree_flatten instead.
python3.10-treex>     flat, treedef = jax.tree_flatten(obj)
python3.10-treex> tests/test_treex.py::TestTreex::test_is_tree
python3.10-treex> tests/test_treex.py::TestTreex::test_treelist
python3.10-treex> tests/test_treex.py::TestTreex::test_repr
python3.10-treex> tests/test_treex.py::TestTreex::test_tabulate
python3.10-treex>   /nix/store/nv9a929c9yvqbp8i040fal36202gzfhw-python3.10-treeo-0.0.11/lib/python3.10/site-packages/treeo/api.py:228: FutureWarning: jax.tree_unflatten is deprecated, and will be removed in a future release. Use jax.tree_util.tree_unflatten instead.
python3.10-treex>     obj = jax.tree_unflatten(treedef, flat)
python3.10-treex> tests/test_treex.py::TestTreex::test_tabulate
python3.10-treex> tests/test_treex.py::TestTreex::test_tabulate_inputs
python3.10-treex> tests/test_treex.py::TestTreex::test_uninitialized_tabulate
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/treex/module.py:241: FutureWarning: jax.tree_flatten is deprecated, and will be removed in a future release. Use jax.tree_util.tree_flatten instead.
python3.10-treex>     flat, _ = jax.tree_flatten(self)
python3.10-treex> tests/test_treex.py::TestTreex::test_tabulate
python3.10-treex> tests/test_treex.py::TestTreex::test_tabulate_inputs
python3.10-treex> tests/test_treex.py::TestTreex::test_uninitialized_tabulate
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/treex/utils.py:167: FutureWarning: jax.tree_flatten is deprecated, and will be removed in a future release. Use jax.tree_util.tree_flatten instead.
python3.10-treex>     tree_types = jax.tree_flatten(
python3.10-treex> tests/test_treex.py::TestTreex::test_tabulate
python3.10-treex> tests/test_treex.py::TestTreex::test_tabulate_inputs
python3.10-treex> tests/test_treex.py::TestTreex::test_uninitialized_tabulate
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/treex/utils.py:375: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     count = sum((x.size if hasattr(x, "size") else 0 for x in jax.tree_leaves(obj)), 0)
python3.10-treex> tests/test_treex.py::TestTreex::test_tabulate
python3.10-treex> tests/test_treex.py::TestTreex::test_tabulate_inputs
python3.10-treex> tests/test_treex.py::TestTreex::test_uninitialized_tabulate
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/treex/utils.py:377: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     (x.nbytes if hasattr(x, "nbytes") else 0 for x in jax.tree_leaves(obj)), 0
python3.10-treex> tests/test_treex.py::TestTreex::test_static_annotation
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/test_treex.py:475: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     assert len(jax.tree_leaves(mod)) == 2
python3.10-treex> tests/test_treex.py::TestTreex::test_auto_annotations_inserted
python3.10-treex>   /nix/store/nv9a929c9yvqbp8i040fal36202gzfhw-python3.10-treeo-0.0.11/lib/python3.10/site-packages/treeo/tree.py:252: FutureWarning: jax.tree_flatten is deprecated, and will be removed in a future release. Use jax.tree_util.tree_flatten instead.
python3.10-treex>     jax.tree_flatten(self)
python3.10-treex> tests/metrics/test_loss_and_logs.py::TestLossAndLogs::test_basic
python3.10-treex> tests/metrics/test_loss_and_logs.py::TestLossAndLogs::test_batch_loss
python3.10-treex> tests/metrics/test_losses.py::TestAuxLosses::test_basic
python3.10-treex> tests/metrics/test_losses.py::TestAuxLosses::test_named
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/treex/metrics/losses.py:127: FutureWarning: jax.tree_flatten is deprecated, and will be removed in a future release. Use jax.tree_util.tree_flatten instead.
python3.10-treex>     fields_info: tp.List[to.FieldInfo] = jax.tree_flatten(
python3.10-treex> tests/metrics/test_loss_and_logs.py::TestLossAndLogs::test_basic
python3.10-treex> tests/metrics/test_loss_and_logs.py::TestLossAndLogs::test_batch_loss
python3.10-treex> tests/metrics/test_metrics.py::TestAuxMetrics::test_basic
python3.10-treex> tests/metrics/test_metrics.py::TestAuxMetrics::test_named
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/treex/metrics/metrics.py:117: FutureWarning: jax.tree_flatten is deprecated, and will be removed in a future release. Use jax.tree_util.tree_flatten instead.
python3.10-treex>     fields_info: tp.List[to.FieldInfo] = jax.tree_flatten(
python3.10-treex> tests/nn/test_conv.py::ConvTest::test_jit
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_conv.py:147: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     )
python3.10-treex> tests/nn/test_conv.py::ConvTest::test_slice
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_conv.py:125: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(module.filter(tx.Parameter))
python3.10-treex> tests/nn/test_conv.py::ConvTest::test_slice
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_conv.py:129: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(module.filter(tx.State))
python3.10-treex> tests/nn/test_conv.py::ConvTest::test_tree
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_conv.py:117: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(module)
python3.10-treex> tests/nn/test_conv.py::ConvTransposeTest::test_jit
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_conv.py:270: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     )
python3.10-treex> tests/nn/test_conv.py::ConvTransposeTest::test_slice
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_conv.py:248: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(module.filter(tx.Parameter))
python3.10-treex> tests/nn/test_conv.py::ConvTransposeTest::test_slice
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_conv.py:252: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(module.filter(tx.State))
python3.10-treex> tests/nn/test_conv.py::ConvTransposeTest::test_tree
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_conv.py:240: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(module)
python3.10-treex> tests/nn/test_dropout.py::DropoutTest::test_jit
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_dropout.py:112: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     )
python3.10-treex> tests/nn/test_dropout.py::DropoutTest::test_slice
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_dropout.py:87: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(module.filter(tx.Parameter))
python3.10-treex> tests/nn/test_dropout.py::DropoutTest::test_slice
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_dropout.py:91: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(module.filter(tx.State))
python3.10-treex> tests/nn/test_dropout.py::DropoutTest::test_tree
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_dropout.py:80: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(module)
python3.10-treex> tests/nn/test_embed.py::TestEmbed::test_tree
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_embed.py:97: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(module)
python3.10-treex> tests/nn/test_embed.py::TestEmbed::test_slice
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_embed.py:105: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(module.filter(tx.Parameter))
python3.10-treex> tests/nn/test_embed.py::TestEmbed::test_slice
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_embed.py:109: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(module.filter(tx.State))
python3.10-treex> tests/nn/test_embed.py::TestEmbed::test_jit
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_embed.py:127: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     )
python3.10-treex> tests/nn/test_flax_module.py::TestFlaxModule::test_pretrained_flax_module
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_flax_module.py:65: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     )
python3.10-treex> tests/nn/test_flax_module.py::TestFlaxModule::test_pretrained_flax_module
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_flax_module.py:72: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     )
python3.10-treex> tests/nn/test_flax_module.py::TestFlaxModule::test_pretrained_flax_module
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_flax_module.py:105: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     )
python3.10-treex> tests/nn/test_flax_module.py::TestFlaxModule::test_pretrained_flax_module_no_rng
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_flax_module.py:141: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     )
python3.10-treex> tests/nn/test_flax_module.py::TestFlaxModule::test_pretrained_flax_module_no_rng
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_flax_module.py:179: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     )
python3.10-treex> tests/nn/test_linear.py::LinearTest::test_jit
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_linear.py:137: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     )
python3.10-treex> tests/nn/test_linear.py::LinearTest::test_slice
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_linear.py:115: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(module.filter(tx.Parameter))
python3.10-treex> tests/nn/test_linear.py::LinearTest::test_slice
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_linear.py:119: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(module.filter(tx.State))
python3.10-treex> tests/nn/test_linear.py::LinearTest::test_tree
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_linear.py:107: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(module)
python3.10-treex> tests/nn/test_norm.py::BatchNormTest::test_eval
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_norm.py:186: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     )
python3.10-treex> tests/nn/test_norm.py::BatchNormTest::test_eval
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_norm.py:193: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     )
python3.10-treex> tests/nn/test_norm.py::BatchNormTest::test_jit
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_norm.py:158: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     )
python3.10-treex> tests/nn/test_norm.py::BatchNormTest::test_jit
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_norm.py:165: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     )
python3.10-treex> tests/nn/test_norm.py::BatchNormTest::test_slice
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_norm.py:130: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(module.filter(tx.Parameter))
python3.10-treex> tests/nn/test_norm.py::BatchNormTest::test_slice
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_norm.py:133: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(module.filter(tx.BatchStat))
python3.10-treex> tests/nn/test_norm.py::BatchNormTest::test_slice
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_norm.py:136: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(
python3.10-treex> tests/nn/test_norm.py::BatchNormTest::test_tree
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_norm.py:122: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(module)
python3.10-treex> tests/nn/test_norm.py::LayerNormTest::test_eval
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_norm.py:331: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     )
python3.10-treex> tests/nn/test_norm.py::LayerNormTest::test_jit
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_norm.py:310: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     )
python3.10-treex> tests/nn/test_norm.py::LayerNormTest::test_slice
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_norm.py:282: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(module.filter(tx.Parameter))
python3.10-treex> tests/nn/test_norm.py::LayerNormTest::test_slice
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_norm.py:285: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(module.filter(tx.BatchStat))
python3.10-treex> tests/nn/test_norm.py::LayerNormTest::test_slice
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_norm.py:288: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(
python3.10-treex> tests/nn/test_norm.py::LayerNormTest::test_tree
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_norm.py:274: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(module)
python3.10-treex> tests/nn/test_norm.py::GroupNormTest::test_eval
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_norm.py:512: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     )
python3.10-treex> tests/nn/test_norm.py::GroupNormTest::test_jit
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_norm.py:491: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     )
python3.10-treex> tests/nn/test_norm.py::GroupNormTest::test_slice
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_norm.py:463: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(module.filter(tx.Parameter))
python3.10-treex> tests/nn/test_norm.py::GroupNormTest::test_slice
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_norm.py:466: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(module.filter(tx.BatchStat))
python3.10-treex> tests/nn/test_norm.py::GroupNormTest::test_slice
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_norm.py:469: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(
python3.10-treex> tests/nn/test_norm.py::GroupNormTest::test_tree
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_norm.py:455: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     flat = jax.tree_leaves(module)
python3.10-treex> tests/nn/test_recurrent.py::TestGRU::test_jit
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_recurrent.py:66: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     print(jax.tree_leaves(module))
python3.10-treex> tests/nn/test_recurrent.py::TestGRU::test_jit
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_recurrent.py:67: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     print(jax.tree_leaves(module2))
python3.10-treex> tests/nn/test_recurrent.py::TestGRU::test_jit
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_recurrent.py:74: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     )
python3.10-treex> tests/nn/test_sequential.py::TestSequence::test_pytree
python3.10-treex>   /tmp/nix-shell.mYjVYj/nix-build-python3.10-treex-0.6.11.drv-0/source/tests/nn/test_sequential.py:38: FutureWarning: jax.tree_leaves is deprecated, and will be removed in a future release. Use jax.tree_util.tree_leaves instead.
python3.10-treex>     leaves = jax.tree_leaves(mlp)
python3.10-treex> -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
python3.10-treex> =========================== short test summary info ============================
python3.10-treex> FAILED tests/test_treex.py::TestTreex::test_is_tree - assert False
python3.10-treex> FAILED tests/test_treex.py::TestTreex::test_list - AssertionError: assert False
python3.10-treex> FAILED tests/test_treex.py::TestTreex::test_treelist - assert False
python3.10-treex> ================= 3 failed, 147 passed, 101 warnings in 25.12s =================
python3.10-treex> /nix/store/b09v23lirgvci3wzszh22mbkdfj0h0yq-stdenv-linux/setup: line 1582: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/0f2skxjva1ri708y1v1jnhwqpk6x3kcr-python3.10-treex-0.6.11.drv' failed with exit code 1
error: 1 dependencies of derivation '/nix/store/cnh9sd55d67r9jsrn0ikqm6d2b0cknxm-python3.10-elegy-0.8.6.drv' failed to build
```
