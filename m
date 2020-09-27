From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fsspec: fix tests on darwin, 0.7.4 -> 0.8.3
Date: Sun, 27 Sep 2020 18:56:56 +0000
Message-ID: <98932.r497102619@nixpkgs.nixlore.dev>
In-Reply-To: <98932@nixpkgs.nixlore.dev>
References: <98932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98932#pullrequestreview-497102619
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the bump seems to cause some dask regressions for me, can someone else try building?

```
builder for '/nix/store/ih6vk98llklc0dbzvwvkdi46d8fkisr9-python3.7-dask-2.22.0.drv' failed with exit code 1; last 10 log lines:
    #3369
  XFAIL dask/tests/test_order.py::test_avoid_upwards_branching[edcba]
    Can't please 'em all
  XFAIL dask/tests/test_order.py::test_run_smaller_sections[abcde]
    This is challenging to do precisely
  XFAIL dask/tests/test_order.py::test_run_smaller_sections[edcba]
    This is challenging to do precisely
  XFAIL dask/tests/test_order.py::test_avoid_upwards_branching[abcde]
    Can't please 'em all
  = 4 failed, 6628 passed, 779 skipped, 41 xfailed, 1 xpassed, 6 warnings in 227.52s (0:03:47) =
cannot build derivation '/nix/store/n1xfwcak67iynn73665lchm9xiiy4gi1-python3.7-dask-glm-0.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jlxn22zv95v9wr10s763lhraq30mi5xc-python3.7-distributed-2.23.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jpcp4cxamsdhd0xih4qp7hblha3dpfa8-python3.7-intake-0.6.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c2zg61x7j71fsyw5amkvhx28h6ps2mri-python3.7-pyFFTW-0.12.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7nw74ksarinhfbvblz9f756dl01q57rf-python3.7-scikit-image-0.17.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/z54lxsg3wdwaklfhrsxaczy6wib6rrcr-python3.7-sparse-0.10.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/37j0ph9r2m8zq8wjx9bfk8yk71v4l5zx-caffe-1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3lrascq2xrcj5lvm4gfa9h0xnv8q5rwc-python3.7-PIMS-0.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qbqq7l9rfsqa1yl2v41sh5c9mz6z705d-python3.7-aplpy-2.0.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/31h5jssjijb8im8sxr5in8l256mqf3xf-python3.7-batchgenerators-0.20.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qi95b4krrrgzr1pbk01wmyikazx5i7d2-python3.7-clifford-1.3.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m6slg7hwp3p0ajikhyhc6dx59vwn2p3c-python3.7-dask-gateway-0.8.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ymhksmpgcnjh89z7xnl1ph69g8hk98n3-python3.7-dask-jobqueue-0.7.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5nhk7ynjcmssh2vrs50gx1lhnmw3rjav-python3.7-dask-ml-1.6.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/qbb21g5ycxyk3fpnk4sw8m1avivzpsrr-python3.7-dask-mpi-2.21.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ga7yx9xmm47rmrx1r4z00n88srz1h1ic-python3.7-dask-xgboost-0.1.11.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6dy3swmg9iv2fsi3k88xi8v91amkbc68-python3.7-datashader-0.11.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/89w4xdfd6v40wcp1dgj5xj4qy0bxi6l1-python3.7-glymur-0.8.18.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6pnz2z30z8y050qp26anfgk9c04qdyjw-python3.7-image-match-1.1.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5grpsmi2lnc0fa7lk76gqamm90kh86gb-python3.7-imagecorruptions-1.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pxaa1lf2zffj8xwypmylxpn5d4nsapy2-python3.7-rl-coach-1.0.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kyiyvfxgzrsykwwsa63flw7f0vqd6020-python3.7-streamz-0.5.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mp458a8zny84zbr4mgy9fll71py4v8a4-python3.7-stumpy-1.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/9s6dzpl3nkahzw4wal8q6wprd2c1v5rl-python3.7-tensorly-0.4.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2843i0rjm23rq70660416in947p8q1z4-python3.7-dask-image-0.3.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/q13f6r2ancymvn34yxdymfnym9rnkpch-python3.7-imgaug-0.4.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/mkww0klry8hhlv2zyzddzv6l90wa08vs-python3.7-spectral-cube-0.4.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/q7wzzcgqpws4a8bnnz6vs6rh90zsfzvv-python3.7-stytra-0.8.34.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/nnlg9gr31ifhav2ifsfhkw01q812r3sl-python3.7-sunpy-1.0.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/l06hwyhiins24hi5hdzhzsfs3d7w13kc-python3.7-mask-rcnn-2.1.drv': 2 dependencies couldn't be built
```
