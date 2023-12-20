From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python flask module crashing when passed the --debug flag
Date: Wed, 20 Dec 2023 02:04:18 +0000
Message-ID: <245450.c1863738998@nixpkgs.nixlore.dev>
In-Reply-To: <245450@nixpkgs.nixlore.dev>
References: <245450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245450#issuecomment-1863738998
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried again with the repro script, still unable to get the failure (even if I manually trigger a reload with touch). Maybe the issue is related to kernel version (or darwin specific?). Also the code for handling the reload [is actually in werkzeug](https://github.com/pallets/werkzeug/blob/eafbed0ce2a6bdf60e62de82bf4a8365188ac334/src/werkzeug/_reloader.py#L167), that's `[sys.executable, *sys.orig_argv[1:]]` for our default python version. May you prepend the following code to `app.py` and see what it prints?

```python
import sys
print([sys.executable, *sys.orig_argv[1:]])
```
