From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-bin: HTTPS for homepage and updateScript
Date: Thu, 07 Oct 2021 11:01:11 +0000
Message-ID: <140658.c937683939@nixpkgs.nixlore.dev>
In-Reply-To: <140658@nixpkgs.nixlore.dev>
References: <140658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140658#issuecomment-937683939
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does update the `release_sources.nix` but shows ignored exception at end:
```
Press Enter key to continue...

Running update for:
 - firefox-release-bin-unwrapped-92.0.1: UPDATING ...
 - firefox-release-bin-unwrapped-92.0.1: DONE.

Packages updated!
Exception ignored in: <function BaseSubprocessTransport.__del__ at 0x7f8cd43da670>
Traceback (most recent call last):
  File "/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/lib/python3.9/asyncio/base_subprocess.py", line 126, in __del__
    self.close()
  File "/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/lib/python3.9/asyncio/base_subprocess.py", line 104, in close
    proto.pipe.close()
  File "/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/lib/python3.9/asyncio/unix_events.py", line 536, in close
    self._close(None)
  File "/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/lib/python3.9/asyncio/unix_events.py", line 560, in _close
    self._loop.call_soon(self._call_connection_lost, exc)
  File "/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/lib/python3.9/asyncio/base_events.py", line 746, in call_soon
    self._check_closed()
  File "/nix/store/97w52ckcjnfiz89h3lh7zf1kysgfm2s8-python3-3.9.6/lib/python3.9/asyncio/base_events.py", line 510, in _check_closed
    raise RuntimeError('Event loop is closed')
RuntimeError: Event loop is closed
```
Is this related to this PR or not?
