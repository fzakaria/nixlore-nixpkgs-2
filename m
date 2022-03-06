From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minio: 2022-02-24T22-12-01Z -> 2022-03-17T06-34-49Z
Date: Sun, 06 Mar 2022 17:03:21 +0000
Message-ID: <162207.c1059999542@nixpkgs.nixlore.dev>
In-Reply-To: <162207@nixpkgs.nixlore.dev>
References: <162207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162207#issuecomment-1059999542
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version [2022-03-03T21-21-16Z](https://github.com/minio/minio/commit/04bbede17d5c52a93101e626c815681c8c252d73) is available. Tried to build it but three packages failed to build during the process (there might be more):

```
error: builder for '/nix/store/i78lkr7z8fg9z9vf0w6swjjwx5v8nx9j-streamlit-1.2.0.drv' failed with exit code 1;
       last 10 log lines:
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > running install tests
       > no Makefile or custom installCheckPhase, doing nothing
       > pythonCatchConflictsPhase
       > Found duplicated packages in closure for dependency 'click':
       >   click 7.1.2 (/nix/store/mkgz5mkp95k1qxbrcci01fsp4pjhzkn1-python3.9-click-7.1.2/lib/python3.9/site-packages)
       >   click 8.0.3 (/nix/store/1cpry75j0524vxrf8lkmk6smlraq3r4i-python3.9-click-8.0.3/lib/python3.9/site-packages)
       >
       > Package duplicates found in closure, see above. Usually this happens if two packages depend on different version of the same dependency.
       For full logs, run 'nix log /nix/store/i78lkr7z8fg9z9vf0w6swjjwx5v8nx9j-streamlit-1.2.0.drv'.
error: builder for '/nix/store/py5kyz9502sci4cnzcvbkx0rcmjbr6yf-python3.10-tokenizers-unstable-2021-08-13.drv' failed with exit code 1;
       last 10 log lines:
       >
       > tests/bindings/test_tokenizer.py::TestTokenizer::test_encode
       >   /build/source/bindings/python/tests/bindings/test_tokenizer.py:128: DeprecationWarning: Deprecated in 0.9.4: Encoding.words is deprecated, please use Encoding.word_ids instead.
       >     assert type(output.words) == list
       >
       > -- Docs: https://docs.pytest.org/en/stable/warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/bindings/test_normalizers.py::TestCustomNormalizer::test_instantiate
       > FAILED tests/bindings/test_pre_tokenizers.py::TestCustomPreTokenizer::test_instantiate
       > =========== 2 failed, 124 passed, 3 deselected, 6 warnings in 10.09s ===========
       For full logs, run 'nix log /nix/store/py5kyz9502sci4cnzcvbkx0rcmjbr6yf-python3.10-tokenizers-unstable-2021-08-13.drv'.
error: 1 dependencies of derivation '/nix/store/6my82qcjmyih6jcqvf130saf1yhs500l-python3.10-transformers-4.16.2.drv' failed to build
```
