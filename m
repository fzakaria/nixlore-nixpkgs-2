From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pytorch-pfn-extras: fix build error
Date: Sat, 09 Sep 2023 04:39:05 +0000
Message-ID: <253845.c1712412524@nixpkgs.nixlore.dev>
In-Reply-To: <253845@nixpkgs.nixlore.dev>
References: <253845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253845#issuecomment-1712412524
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 253845` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- python310Packages.ffcv
- python310Packages.ffcv.dist
- python310Packages.pytorch-pfn-extras
- python310Packages.pytorch-pfn-extras.dist
- python311Packages.pytorch-pfn-extras
- python311Packages.pytorch-pfn-extras.dist

Should we disable this test for aarch64-linux?
Error Log
```
_________________________ test_data_loader_persistent __________________________

self = <torch.utils.data.dataloader._MultiProcessingDataLoaderIter object at 0xffffd26c8430>
timeout = 5.0

    def _try_get_data(self, timeout=_utils.MP_STATUS_CHECK_INTERVAL):
        # Tries to fetch data from `self._data_queue` once for a given timeout.
        # This can also be used as inner loop of fetching without timeout, with
        # the sender status as the loop condition.
        #
        # This raises a `RuntimeError` if any worker died expectedly. This error
        # can come from either the SIGCHLD handler in `_utils/signal_handling.py`
        # (only for non-Windows platforms), or the manual check below on errors
        # and timeouts.
        #
        # Returns a 2-tuple:
        #   (bool: whether successfully get data, any: data if successful else None)
        try:
>           data = self._data_queue.get(timeout=timeout)

/nix/store/qshs9w8gv2cr18jxccd6rgch3r3hlk15-python3.10-torch-2.0.1/lib/python3.10/site-packages/torch/utils/data/dataloader.py:1132:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _
/nix/store/lh55pkrqdz2wvaqshlhs65mxazgsrzld-python3-3.10.12/lib/python3.10/multiprocessing/queues.py:113: in get
    if not self._poll(timeout):
/nix/store/lh55pkrqdz2wvaqshlhs65mxazgsrzld-python3-3.10.12/lib/python3.10/multiprocessing/connection.py:257: in poll
    return self._poll(timeout)
/nix/store/lh55pkrqdz2wvaqshlhs65mxazgsrzld-python3-3.10.12/lib/python3.10/multiprocessing/connection.py:424: in _poll
    r = wait([self], timeout)
/nix/store/lh55pkrqdz2wvaqshlhs65mxazgsrzld-python3-3.10.12/lib/python3.10/multiprocessing/connection.py:931: in wait
    ready = selector.select(timeout)
/nix/store/lh55pkrqdz2wvaqshlhs65mxazgsrzld-python3-3.10.12/lib/python3.10/selectors.py:416: in select
    fd_event_list = self._selector.poll(timeout)
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

signum = 17
frame = <frame at 0xffffd2207240, file '/nix/store/lh55pkrqdz2wvaqshlhs65mxazgsrzld-python3-3.10.12/lib/python3.10/selectors.py', line 417, code select>

    def handler(signum, frame):
        # This following call uses `waitid` with WNOHANG from C side. Therefore,
        # Python can still get and update the process status successfully.
>       _error_if_any_worker_fails()
E       RuntimeError: DataLoader worker (pid 880) is killed by signal: Aborted.

/nix/store/qshs9w8gv2cr18jxccd6rgch3r3hlk15-python3.10-torch-2.0.1/lib/python3.10/site-packages/torch/utils/data/_utils/signal_handling.py:66: RuntimeError

The above exception was the direct cause of the following exception:

    def test_data_loader_persistent():
        dataset = DummyDataset()
        dataloader = ppe.dataloaders.DataLoader(
            dataset, num_workers=1, persistent_workers=True
        )
        dataset.start = 0
        for i in range(10):
>           for _ in dataloader:

tests/pytorch_pfn_extras_tests/dataloader_test/test_dataloader.py:34:
```
