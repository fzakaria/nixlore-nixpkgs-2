From: "Prism019" <Prism019@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK3 and GTK4 applications fail to display Noto CJK fonts.
Date: Sat, 03 Dec 2022 05:38:02 +0000
Message-ID: <204181.c1336071186@nixpkgs.nixlore.dev>
In-Reply-To: <204181@nixpkgs.nixlore.dev>
References: <204181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204181#issuecomment-1336071186
X-GitHub-Login: Prism019
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran that command (without fetching the exact same image you posted from hydra) and the build failed due to a test suite from python-aiohttp:
```
error: builder for '/nix/store/i4hbjzgswmxq89nvaycajqxs4a2jf76v-python3.10-aiohttp-3.8.3.drv' failed with exit code 1;
       last 10 log lines:
       > XFAIL test_web_server.py::test_unsupported_upgrade[pyloop]
       >   The behavior of C-extensions differs from pure-Python: https://github.com/aio-libs/aiohttp/issues/6446
       > XFAIL test_web_urldispatcher.py::test_decoded_url_match[pyloop-urldecoded_route]
       >   Regression in v3.7: https://github.com/aio-libs/aiohttp/issues/5621
       > XFAIL test_web_urldispatcher.py::test_decoded_url_match[pyloop-urldecoded_route_with_regex]
       >   Regression in v3.7: https://github.com/aio-libs/aiohttp/issues/5621
       > XFAIL test_web_urldispatcher.py::test_decoded_url_match[pyloop-urlencoded_route]
       >   Regression in v3.7: https://github.com/aio-libs/aiohttp/issues/5621
       > ERROR test_web_sendfile_functional.py::test_static_file_if_none_match[no_sendfile-pyloop-additional_etags1-]
       > = 2550 passed, 17 skipped, 6 deselected, 10 xfailed, 1 error in 234.52s (0:03:54) =
       For full logs, run 'nix log /nix/store/i4hbjzgswmxq89nvaycajqxs4a2jf76v-python3.10-aiohttp-3.8.3.drv'.
```
Sorry that this is being difficult.
