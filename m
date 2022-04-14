From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jaxlib: fixed build with newer bazel version
Date: Thu, 14 Apr 2022 23:00:58 +0000
Message-ID: <168716.c1099702700@nixpkgs.nixlore.dev>
In-Reply-To: <168716@nixpkgs.nixlore.dev>
References: <168716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168716#issuecomment-1099702700
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like dm-haiku is failing and that's causing everything else to break as well. Here's the dm-haiku failure:
```
_______________________ Bfloat16Test.test_float16_ConvND _______________________
[gw27] linux -- Python 3.9.11 /nix/store/bvzpppawf2naqv3qhxqv66jxaq3iaxyj-python3-3.9.11/bin/python3.9

self = <haiku._src.integration.half_test.Bfloat16Test testMethod=test_float16_ConvND>
module_fn = <function <lambda> at 0x7ffddbfe3790>, shape = (8, 2, 2)
dtype = <class 'jax.numpy.float32'>

    @test_utils.combined_named_parameters(descriptors.ALL_MODULES)
    def test_float16(self, module_fn: descriptors.ModuleFn, shape, dtype):
>     self.assert_dtype(jnp.float16, module_fn, shape, dtype)

haiku/_src/integration/half_test.py:30:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
haiku/_src/integration/common.py:70: in assert_dtype
    params, state = jax.eval_shape(init_fn, rng, x)
/nix/store/ks717j3i6cfyz2qwchcnxw25sk8hw9xy-python3.9-jax-0.3.5/lib/python3.9/site-packages/jax/_src/api.py:2951: in eval_shape
    out = pe.abstract_eval_fun(wrapped_fun.call_wrapped,
/nix/store/ks717j3i6cfyz2qwchcnxw25sk8hw9xy-python3.9-jax-0.3.5/lib/python3.9/site-packages/jax/interpreters/partial_eval.py:513: in abstract_eval_fun
    _, avals_out, _ = trace_to_jaxpr_dynamic(
/nix/store/ks717j3i6cfyz2qwchcnxw25sk8hw9xy-python3.9-jax-0.3.5/lib/python3.9/site-packages/jax/_src/profiler.py:206: in wrapper
    return func(*args, **kwargs)
/nix/store/ks717j3i6cfyz2qwchcnxw25sk8hw9xy-python3.9-jax-0.3.5/lib/python3.9/site-packages/jax/interpreters/partial_eval.py:1737: in trace_to_jaxpr_dynamic
    jaxpr, out_avals, consts = trace_to_subjaxpr_dynamic(
/nix/store/ks717j3i6cfyz2qwchcnxw25sk8hw9xy-python3.9-jax-0.3.5/lib/python3.9/site-packages/jax/interpreters/partial_eval.py:1774: in trace_to_subjaxpr_dynamic
    ans = fun.call_wrapped(*in_tracers_)
/nix/store/ks717j3i6cfyz2qwchcnxw25sk8hw9xy-python3.9-jax-0.3.5/lib/python3.9/site-packages/jax/linear_util.py:166: in call_wrapped
    ans = self.f(*args, **dict(self.params, **kwargs))
/nix/store/ks717j3i6cfyz2qwchcnxw25sk8hw9xy-python3.9-jax-0.3.5/lib/python3.9/site-packages/jax/linear_util.py:166: in call_wrapped
    ans = self.f(*args, **dict(self.params, **kwargs))
haiku/_src/integration/common.py:64: in init_fn
    params, state = g.init(rng, x)
haiku/_src/transform.py:381: in init_fn
    f(*args, **kwargs)
haiku/_src/integration/common.py:53: in g
    return mod(x)
haiku/_src/module.py:433: in wrapped
    out = f(*args, **kwargs)
haiku/_src/module.py:300: in run_interceptors
    return next_fun(*args, **kwargs)
haiku/_src/module.py:296: in next_fun
    return interceptor_fun(next_fun, args, kwargs, ctx)
haiku/_src/mixed_precision.py:239: in _mixed_precision_interceptor
    out = next_f(*args, **kwargs)
haiku/_src/module.py:298: in next_fun
    return bound_method(*args, **kwargs)
haiku/_src/conv.py:200: in __call__
    w = hk.get_parameter("w", w_shape, inputs.dtype, init=w_init)
haiku/_src/base.py:347: in get_parameter
    param = run_creators(param_creator_stack, context, shape, dtype, init)
haiku/_src/base.py:416: in run_creators
    return next_creator(shape, dtype, init)
haiku/_src/base.py:412: in next_creator
    return stack_copy.popleft()(next_creator, shape, dtype, init, context)
haiku/_src/integration/common.py:43: in ones_creator
    self.assertEqual(dtype, test_dtype, msg=context.full_name)
E   AssertionError: dtype('float32') != <class 'jax.numpy.float16'> : conv_nd/w
```
I'm not sure if that's caused by this PR, but it looks new AFAICT.
