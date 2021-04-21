From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.dsmr-parser: init at 0.29
Date: Wed, 21 Apr 2021 22:32:26 +0000
Message-ID: <120118.c824405388@nixpkgs.nixlore.dev>
In-Reply-To: <120118@nixpkgs.nixlore.dev>
References: <120118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120118#issuecomment-824405388
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
>       assert (
            'humidifier_state{domain="humidifier",'
            'entity="humidifier.dehumidifier",'
            'friendly_name="Dehumidifier"} 1.0' in body
        )
E       assert 'humidifier_state{domain="humidifier",entity="humidifier.dehumidifier",friendly_name="Dehumidifier"} 1.0' in ['# HELP python_gc_objects_collected_total Objects collected during gc', '# TYPE python_gc_objects_collected_total cou...al{generation="2"} 128497.0', '# HELP python_gc_objects_uncollectable_total Uncollectable object found during GC', ...]

FAILED tests/components/prometheus/test_init.py::test_view[pyloop] - assert '...
===== 1 failed, 8111 passed, 5 skipped, 6551 warnings in 706.71s (0:11:46) =====
error: builder for '/nix/store/80yczd6fh59j9sp8qrnkw07r7hdyi6gi-homeassistant-2021.4.6.drv' failed with exit code 1;
       last 10 log lines:
       >       raise value.with_traceback(tb)
       >     File "<template>", line 1, in top-level template code
       >   jinja2.exceptions.UndefinedError: 'error_invalid' is undefined
       >
       >     warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))
       >
       > -- Docs: https://docs.pytest.org/en/stable/warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/components/prometheus/test_init.py::test_view[pyloop] - assert '...
       > ===== 1 failed, 8111 passed, 5 skipped, 6551 warnings in 706.71s (0:11:46) =====
```
I'm not sure what is wrong with this prometheus test, it is conveniently cut off, so that we can't verify the issue from the logs. It is spurious, I have not been able to reproduce it locally. :disappointed:
