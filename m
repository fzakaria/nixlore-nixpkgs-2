From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] bepasty: 0.5.0 -> 1.0.0
Date: Wed, 16 Jun 2021 20:54:46 +0000
Message-ID: <116429.c862719869@nixpkgs.nixlore.dev>
In-Reply-To: <116429@nixpkgs.nixlore.dev>
References: <116429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116429#issuecomment-862719869
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when running `bepasty-server`:
```
[nix-shell:~/.cache/nixpkgs-review/pr-116429-1/nixpkgs]$ /nix/store/f33bd2pzfdq1753zsn2f63hvmz1fg3q3-python3.8-bepasty-1.0.0/bin/bepasty-server --port 9999
Error processing line 3 of /nix/store/wcl7qma99g31s3c78zvxlqcfkxpavj9d-python3.8-XStatic-1.0.2/lib/python3.8/site-packages/XStatic-1.0.2-py3.8-nspkg.pth:

  Traceback (most recent call last):
    File "/nix/store/66fbv9mmx1j4hrn9y06kcp73c3yb196r-python3-3.8.9/lib/python3.8/site.py", line 169, in addpackage
      exec(line)
    File "<string>", line 1, in <module>
    File "<frozen importlib._bootstrap>", line 553, in module_from_spec
  AttributeError: 'NoneType' object has no attribute 'loader'

Remainder of file ignored
 * Starting bepasty server...
 * Serving Flask app "bepasty.app" (lazy loading)
 * Environment: production
   WARNING: This is a development server. Do not use it in a production deployment.
   Use a production WSGI server instead.
 * Debug mode: off
 * Running on http://127.0.0.1:9999/ (Press CTRL+C to quit)
127.0.0.1 - - [16/Jun/2021 22:52:26] "GET / HTTP/1.1" 200 -
```
there are some errors regarding xstatic, however it may not be an issue here? the page looks okay when loading it:
![image](https://user-images.githubusercontent.com/115218/122292052-d6bdbb80-cef5-11eb-879a-ccc6e9f2355b.png)
