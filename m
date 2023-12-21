From: "awooff" <awooff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python flask module crashing when passed the --debug flag
Date: Thu, 21 Dec 2023 15:24:28 +0000
Message-ID: <245450.c1866481653@nixpkgs.nixlore.dev>
In-Reply-To: <245450@nixpkgs.nixlore.dev>
References: <245450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245450#issuecomment-1866481653
X-GitHub-Login: awooff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heya, thank you for your patience :)
I've prepended it to my `app.py`, full file is now just this:
```python
from flask import Flask
import sys
print([sys.executable, *sys.orig_argv[1:]])

app = Flask(__name__)

@app.route('/')
def hello_world():
        return '<p>Hiya! It all works :)</p>'
```
And the following output is this:
```bash
processor main• 8.1s ❱ flask --app processor run --debug
['/nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/bin/python3.10', '/nix/store/n0syiwyy2bxg30l13sia42y13isgacqg-python3.10-flask-2.2.3/bin/.flask-wrapped', '--app', 'processor', 'run', '--debug']
 * Serving Flask app 'processor'
 * Debug mode: on
WARNING: This is a development server. Do not use it in a production deployment. Use a production WSGI server instead.
 * Running on http://127.0.0.1:5000
Press CTRL+C to quit
 * Restarting with watchdog (inotify)
  File "/nix/store/n0syiwyy2bxg30l13sia42y13isgacqg-python3.10-flask-2.2.3/bin/flask", line 2
    PATH=${PATH:+':'$PATH':'}
         ^
SyntaxError: invalid syntax
```
