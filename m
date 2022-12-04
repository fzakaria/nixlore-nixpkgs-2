From: "mariaa144" <mariaa144@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OnionShare missing gevent-socketio for annonymous chat
Date: Sun, 04 Dec 2022 11:45:29 +0000
Message-ID: <204463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204463
X-GitHub-Login: mariaa144
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Running the annonymous chat returns and error about `Invalid async_mode specified`. I think the issue can be resolved by installing `gevent-socketio` but I haven't tested it.

See: https://github.com/onionshare/onionshare/issues/1510

### Steps To Reproduce
`onionshare-cli --chat`
```
Traceback (most recent call last):
  File "/nix/store/gn3bq4a5aks8h10vynwc2hdb2ygn8bri-onionshare-cli-2.6/bin/.onionshare-cli-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/gn3bq4a5aks8h10vynwc2hdb2ygn8bri-onionshare-cli-2.6/lib/python3.10/site-packages/onionshare_cli/__init__.py", line 299, in main
    web = Web(common, False, mode_settings, mode)
  File "/nix/store/gn3bq4a5aks8h10vynwc2hdb2ygn8bri-onionshare-cli-2.6/lib/python3.10/site-packages/onionshare_cli/web/web.py", line 171, in __init__
    self.socketio.init_app(self.app)
  File "/nix/store/cxcndcf0hcc6ny82fadqkr9ch5fsf2c2-python3.10-Flask-SocketIO-5.1.1/lib/python3.10/site-packages/flask_socketio/__init__.py", line 243, in init_app
    self.server = socketio.Server(**self.server_options)
  File "/nix/store/92smcwsggji5invw07d6md14iwk4xdyc-python3.10-python-socketio-5.7.1/lib/python3.10/site-packages/socketio/server.py", line 134, in __init__
    self.eio = self._engineio_server_class()(**engineio_options)
  File "/nix/store/7wfmv7l39v52x14fa0r6s8z29sxnmys6-python3.10-python-engineio-4.3.4/lib/python3.10/site-packages/engineio/server.py", line 150, in __init__
    raise ValueError('Invalid async_mode specified')
ValueError: Invalid async_mode specified
```
### Expected behavior
Instead of an error the annonymous chat server should start.

### Notify maintainers
@lourkeur

---
GitHub: https://github.com/NixOS/nixpkgs/issues/204463
