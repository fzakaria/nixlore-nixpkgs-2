From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next: 21.11 iteration 2 - 2021-11-16
Date: Fri, 19 Nov 2021 03:03:49 +0000
Message-ID: <146259.c973685236@nixpkgs.nixlore.dev>
In-Reply-To: <146259@nixpkgs.nixlore.dev>
References: <146259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146259#issuecomment-973685236
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
=========================== short test summary info ============================
ERROR tests/test_inotify_buffer.py::test_move_internal_batch - AssertionError...
============= 107 passed, 5 skipped, 1 warning, 1 error in 37.56s ==============
error: builder for '/nix/store/7mdz81lsn0q04dqazn5qib3qndqs0616-python3.9-watchdog-2.1.6.drv' failed with exit code 1;
```

On NixOS x86_64

```
________________ ERROR at teardown of test_move_internal_batch _________________

recwarn = WarningsRecorder(record=True)

    @pytest.fixture(autouse=True)
    def no_warnings(recwarn):
        """Fail on warning."""
    
        yield
    
        warnings = []
        for warning in recwarn:  # pragma: no cover
            message = str(warning.message)
            filename = warning.filename
            if (
                "Not importing directory" in message
                or "Using or importing the ABCs" in message
                or "dns.hash module will be removed in future versions" in message
                or ("eventlet" in filename and "eventlet" in filename)
            ):
                continue
            warnings.append("{w.filename}:{w.lineno} {w.message}".format(w=warning))
>       assert not warnings
E       AssertionError: assert not ['/nix/store/09sk6r94sgyvb5695y5gz5jl1d97iff4-python3.9-pytest-6.2.5/lib/python3.9/site-packages/_pytest/threadexcepti...ead_events\n    event_buffer = os.read(self._inotify_fd, event_buffer_size)\nOSError: [Errno 9] Bad file descriptor\n']
```
