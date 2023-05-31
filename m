From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/paperless: download NLTK data
Date: Wed, 31 May 2023 17:16:44 +0000
Message-ID: <215750.c1570613212@nixpkgs.nixlore.dev>
In-Reply-To: <215750@nixpkgs.nixlore.dev>
References: <215750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215750#issuecomment-1570613212
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new `paperless-download-nltk-data.service` fails for me after upgrading from NixOS 22.11 to 23.05:
```console
❯ journalctl -u paperless-download-nltk-data.service
May 31 19:11:10 home-server systemd[1]: Starting paperless-download-nltk-data.service...
May 31 19:11:13 home-server python[1311172]: /nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/lib/python3.10/runpy.py:126: RuntimeWarning: 'nltk.downloader' found in sys.modules after import of package 'nltk', but prior to execution of 'nltk.downloader'; this may result i>
May 31 19:11:13 home-server python[1311172]:   warn(RuntimeWarning(msg))
May 31 19:11:14 home-server python[1311172]: [nltk_data] Error loading punkt: <urlopen error [Errno -3] Temporary
May 31 19:11:14 home-server python[1311172]: [nltk_data]     failure in name resolution>
May 31 19:11:14 home-server python[1311172]: Error installing package. Retry? [n/y/e]
May 31 19:11:14 home-server python[1311172]: Traceback (most recent call last):
May 31 19:11:14 home-server python[1311172]:   File "/nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/lib/python3.10/runpy.py", line 196, in _run_module_as_main
May 31 19:11:14 home-server python[1311172]:     return _run_code(code, main_globals, None,
May 31 19:11:14 home-server python[1311172]:   File "/nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/lib/python3.10/runpy.py", line 86, in _run_code
May 31 19:11:14 home-server python[1311172]:     exec(code, run_globals)
May 31 19:11:14 home-server python[1311172]:   File "/nix/store/9b4lph7y3pqd5v5nzfm5bv8f8bm6afn0-python3-3.10.11-env/lib/python3.10/site-packages/nltk/downloader.py", line 2544, in <module>
May 31 19:11:14 home-server python[1311172]:     rv = downloader.download(
May 31 19:11:14 home-server python[1311172]:   File "/nix/store/9b4lph7y3pqd5v5nzfm5bv8f8bm6afn0-python3-3.10.11-env/lib/python3.10/site-packages/nltk/downloader.py", line 788, in download
May 31 19:11:14 home-server python[1311172]:     choice = input().strip()
May 31 19:11:14 home-server python[1311172]: EOFError: EOF when reading a line
May 31 19:11:14 home-server systemd[1]: paperless-download-nltk-data.service: Main process exited, code=exited, status=1/FAILURE
May 31 19:11:14 home-server systemd[1]: paperless-download-nltk-data.service: Failed with result 'exit-code'.
May 31 19:11:14 home-server systemd[1]: Failed to start paperless-download-nltk-data.service.
May 31 19:11:14 home-server systemd[1]: paperless-download-nltk-data.service: Triggering OnFailure= dependencies.
May 31 19:11:14 home-server systemd[1]: paperless-download-nltk-data.service: Consumed 890ms CPU time, received 0B IP traffic, sent 1.5K IP traffic.
```
