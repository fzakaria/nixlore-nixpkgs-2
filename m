From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Mon, 07 Aug 2023 00:52:54 +0000
Message-ID: <241558.c1667032666@nixpkgs.nixlore.dev>
In-Reply-To: <241558@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#issuecomment-1667032666
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wanted to make sure the build passed. After testing on a x86_64-linux machine I have a consistent failure with just one of the tests.
here is the stacktrace
```
gradio> test/test_examples.py xxxx.xxxxx.xx.x.....xx                             [ 47%]
gradio> test/test_external.py xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx..xxxxxx......... [ 58%]
gradio> ...xxx                                                                   [ 60%]
gradio> test/test_flagging.py xx.x.xx......                                      [ 63%]
gradio> test/test_interpretation.py .........                                    [ 65%]
gradio> test/test_mix.py .x..x                                                   [ 66%]
gradio> test/test_networking.py ..xx.x                                           [ 67%]
gradio> test/test_pipelines.py x                                                 [ 68%]
gradio> test/test_processing_utils.py .x.x..............x..........x             [ 75%]
gradio> test/test_queueing.py ...............xxx.x....                           [ 80%]
gradio> test/test_reload.py .                                                    [ 81%]
gradio> test/test_routes.py xxxxxxxxxxxxxx.xx...xxxxxxxx                         [ 87%]
gradio> test/test_tunneling.py x                                                 [ 87%]
gradio> test/test_utils.py .xxx....x.......x........xxxxxxxxxxx...xx...........  [100%]
gradio>
gradio> =================================== FAILURES ===================================
gradio> __________________________ TestJSON.test_in_interface __________________________
gradio>
gradio> x = array(['MM'], dtype=object)
gradio>
gradio>     def _ensure_numeric(x):
gradio>         if isinstance(x, np.ndarray):
gradio>             if is_integer_dtype(x) or is_bool_dtype(x):
gradio>                 x = x.astype(np.float64)
gradio>             elif is_object_dtype(x):
gradio>                 try:
gradio> >                   x = x.astype(np.complex128)
gradio> E                   ValueError: complex() arg is a malformed string
gradio>
gradio> /nix/store/0a4c7ypszwhm3zz3hs5qizjkjyq0jqc3-python3.10-pandas-2.0.3/lib/python3.
gradio>
gradio> During handling of the above exception, another exception occurred:
gradio>
gradio> x = array(['MM'], dtype=object)
gradio>
gradio>     def _ensure_numeric(x):
gradio>         if isinstance(x, np.ndarray):
gradio>             if is_integer_dtype(x) or is_bool_dtype(x):
gradio>                 x = x.astype(np.float64)
gradio>             elif is_object_dtype(x):
gradio>                 try:
gradio>                     x = x.astype(np.complex128)
gradio>                 except (TypeError, ValueError):
gradio>                     try:
gradio> >                       x = x.astype(np.float64)
gradio> E                       ValueError: could not convert string to float: 'MM'
gradio>
gradio> /nix/store/0a4c7ypszwhm3zz3hs5qizjkjyq0jqc3-python3.10-pandas-2.0.3/lib/python3.
gradio>
gradio> The above exception was the direct cause of the following exception:
gradio>
gradio> self = <test.test_components.TestJSON object at 0x7fff767a4670>
gradio>
gradio>     @pytest.mark.asyncio
gradio>     async def test_in_interface(self):
gradio>         """
gradio>         Interface, process
gradio>         """
gradio>
gradio>         def get_avg_age_per_gender(data):
gradio>             print(data)
gradio>             return {
gradio>                 "M": int(data[data["gender"] == "M"].mean()),
gradio>                 "F": int(data[data["gender"] == "F"].mean()),
gradio>                 "O": int(data[data["gender"] == "O"].mean()),
gradio>             }
gradio>
gradio>         iface = gr.Interface(
gradio>             get_avg_age_per_gender,
gradio>             gr.Dataframe(headers=["gender", "age"]),
gradio>             "json",
gradio>         )
gradio>         y_data = [
gradio>             ["M", 30],
gradio>             ["F", 20],
gradio>             ["M", 40],
gradio>             ["O", 20],
gradio>             ["F", 30],
gradio>         ]
gradio> >       assert (
gradio>             await iface.process_api(
gradio>                 0, [{"data": y_data, "headers": ["gender", "age"]}], state={}
gradio>             )
gradio>         )["data"][0] == {
gradio>             "M": 35,
gradio>             "F": 25,
gradio>             "O": 20,
gradio>         }
gradio>
gradio> test/test_components.py:1746:
gradio> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
gradio> gradio/blocks.py:1032: in process_api
gradio>     result = await self.call_function(
gradio> gradio/blocks.py:844: in call_function
gradio>     prediction = await anyio.to_thread.run_sync(
gradio> /nix/store/m8ix667n94csdc81m5aq55kfypc1bn3c-python3.10-anyio-3.7.0/lib/python3.1
gradio>     return await get_asynclib().run_sync_in_worker_thread(
gradio> /nix/store/m8ix667n94csdc81m5aq55kfypc1bn3c-python3.10-anyio-3.7.0/lib/python3.1
gradio>     return await future
gradio> /nix/store/m8ix667n94csdc81m5aq55kfypc1bn3c-python3.10-anyio-3.7.0/lib/python3.1
gradio>     result = context.run(func, *args)
gradio> test/test_components.py:1729: in get_avg_age_per_gender
gradio>     "M": int(data[data["gender"] == "M"].mean()),
gradio> /nix/store/0a4c7ypszwhm3zz3hs5qizjkjyq0jqc3-python3.10-pandas-2.0.3/lib/python3.
gradio>     return NDFrame.mean(self, axis, skipna, numeric_only, **kwargs)
gradio> /nix/store/0a4c7ypszwhm3zz3hs5qizjkjyq0jqc3-python3.10-pandas-2.0.3/lib/python3.
gradio>     return self._stat_function(
gradio> /nix/store/0a4c7ypszwhm3zz3hs5qizjkjyq0jqc3-python3.10-pandas-2.0.3/lib/python3.
gradio>     return self._reduce(
gradio> /nix/store/0a4c7ypszwhm3zz3hs5qizjkjyq0jqc3-python3.10-pandas-2.0.3/lib/python3.
gradio>     res = df._mgr.reduce(blk_func)
gradio> /nix/store/0a4c7ypszwhm3zz3hs5qizjkjyq0jqc3-python3.10-pandas-2.0.3/lib/python3.
gradio>     nbs = blk.reduce(func)
gradio> /nix/store/0a4c7ypszwhm3zz3hs5qizjkjyq0jqc3-python3.10-pandas-2.0.3/lib/python3.
gradio>     result = func(self.values)
gradio> /nix/store/0a4c7ypszwhm3zz3hs5qizjkjyq0jqc3-python3.10-pandas-2.0.3/lib/python3.
gradio>     return op(values, axis=axis, skipna=skipna, **kwds)
gradio> /nix/store/0a4c7ypszwhm3zz3hs5qizjkjyq0jqc3-python3.10-pandas-2.0.3/lib/python3.
gradio>     return f(*args, **kwargs)
gradio> /nix/store/0a4c7ypszwhm3zz3hs5qizjkjyq0jqc3-python3.10-pandas-2.0.3/lib/python3.
gradio>     result = alt(values, axis=axis, skipna=skipna, **kwds)
gradio> /nix/store/0a4c7ypszwhm3zz3hs5qizjkjyq0jqc3-python3.10-pandas-2.0.3/lib/python3.
gradio>     result = func(values, axis=axis, skipna=skipna, mask=mask, **kwargs)
gradio> /nix/store/0a4c7ypszwhm3zz3hs5qizjkjyq0jqc3-python3.10-pandas-2.0.3/lib/python3.
gradio>     the_sum = _ensure_numeric(values.sum(axis, dtype=dtype_sum))
gradio> _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
gradio>
gradio> x = array(['MM'], dtype=object)
gradio>
gradio>     def _ensure_numeric(x):
gradio>         if isinstance(x, np.ndarray):
gradio>             if is_integer_dtype(x) or is_bool_dtype(x):
gradio>                 x = x.astype(np.float64)
gradio>             elif is_object_dtype(x):
gradio>                 try:
gradio>                     x = x.astype(np.complex128)
gradio>                 except (TypeError, ValueError):
gradio>                     try:
gradio>                         x = x.astype(np.float64)
gradio>                     except ValueError as err:
gradio>                         # GH#29941 we get here with object arrays containing strs
gradio> >                       raise TypeError(f"Could not convert {x} to numeric") from err
gradio> E                       TypeError: Could not convert ['MM'] to numeric
gradio>
gradio> /nix/store/0a4c7ypszwhm3zz3hs5qizjkjyq0jqc3-python3.10-pandas-2.0.3/lib/python3.10/site-packages/pandas/core/nanops.py:1686: TypeError
gradio> ----------------------------- Captured stdout call -----------------------------
gradio>   gender  age
gradio> 0      M   30
gradio> 1      F   20
gradio> 2      M   40
gradio> 3      O   20
gradio> 4      F   30
```
Nothing jumps at me in particular, so I would advise just disabling the test. Let me know if you disagree.

(in the process of testing I discovered several failures with upstream dependencies that I have reported. Note where related to the changes made here.)

After this test is taken care of, I plan on testing one more time and merging. Like I said before, I am happy to be tagged in any failures or problem discovered during the staging-next phase, I will answer within 24h.
