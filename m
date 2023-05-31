From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Wed, 31 May 2023 15:23:51 +0000
Message-ID: <167249.c1570444831@nixpkgs.nixlore.dev>
In-Reply-To: <167249@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#issuecomment-1570444831
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The whoogle-search **module** is probably not ready yet. I need to figure out how can I test the module in my NixOS testing VM. I forget how I was testing it before :).
>
> What is the easiest way to test it?

Inside a proper Git Checkout, try:
```
nix-build -A nixosTests.whoogle-search
```
You can even ask ofborg to do it for you, via:

@ofborg test whoogle-search

(I just did that myself). I also checked out your fork and it seems the test succeeds to evaluate and run OK, though the logs are not clean:
```
machine # [    8.035551] whoogle-search[734]: Exception in thread Thread-1 (gen_bangs_json):
machine # [    8.039622] whoogle-search[734]: Traceback (most recent call last):
machine # [    8.046068] whoogle-search[734]:   File "/nix/store/nyz4n0vzawbgf86ckrr6hsgvda2d7i6i-python3.10-urllib3-1.26.14/lib/python3.10/site-packages/urllib3/connection.py", line 174, in _new_conn
machine # [    8.049327] whoogle-search[734]:     conn = connection.create_connection(
machine # [    8.050646] whoogle-search[734]:   File "/nix/store/nyz4n0vzawbgf86ckrr6hsgvda2d7i6i-python3.10-urllib3-1.26.14/lib/python3.10/site-packages/urllib3/util/connection.py", line 72, in create_connection
machine # [    8.052996] whoogle-search[734]:     for res in socket.getaddrinfo(host, port, family, socket.SOCK_STREAM):
machine # [    8.055306] whoogle-search[734]:   File "/nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/lib/python3.10/socket.py", line 955, in getaddrinfo
machine # [    8.057387] whoogle-search[734]:     for res in _socket.getaddrinfo(host, port, family, type, proto, flags):
machine # [    8.058619] whoogle-search[734]: socket.gaierror: [Errno -2] Name or service not known
machine # [    8.060093] whoogle-search[734]: During handling of the above exception, another exception occurred:
machine # [    8.061617] whoogle-search[734]: Traceback (most recent call last):
machine # [    8.063172] whoogle-search[734]:   File "/nix/store/nyz4n0vzawbgf86ckrr6hsgvda2d7i6i-python3.10-urllib3-1.26.14/lib/python3.10/site-packages/urllib3/connectionpool.py", line 703, in urlopen
machine # [    8.065616] whoogle-search[734]:     httplib_response = self._make_request(
machine # [    8.066806] whoogle-search[734]:   File "/nix/store/nyz4n0vzawbgf86ckrr6hsgvda2d7i6i-python3.10-urllib3-1.26.14/lib/python3.10/site-packages/urllib3/connectionpool.py", line 386, in _make_request
machine # [    8.069287] whoogle-search[734]:     self._validate_conn(conn)
machine # [    8.070765] whoogle-search[734]:   File "/nix/store/nyz4n0vzawbgf86ckrr6hsgvda2d7i6i-python3.10-urllib3-1.26.14/lib/python3.10/site-packages/urllib3/connectionpool.py", line 1042, in _validate_conn
machine # [    8.074518] whoogle-search[734]:     conn.connect()
machine # [    8.075550] whoogle-search[734]:   File "/nix/store/nyz4n0vzawbgf86ckrr6hsgvda2d7i6i-python3.10-urllib3-1.26.14/lib/python3.10/site-packages/urllib3/connection.py", line 358, in connect
machine # [    8.078127] whoogle-search[734]:     self.sock = conn = self._new_conn()
machine # [    8.079469] whoogle-search[734]:   File "/nix/store/nyz4n0vzawbgf86ckrr6hsgvda2d7i6i-python3.10-urllib3-1.26.14/lib/python3.10/site-packages/urllib3/connection.py", line 186, in _new_conn
machine # [    8.081459] whoogle-search[734]:     raise NewConnectionError(
machine # [    8.082595] whoogle-search[734]: urllib3.exceptions.NewConnectionError: <urllib3.connection.HTTPSConnection object at 0x7fa8e63a7fa0>: Failed to establish a new connection: [Errno -2] Name or service not known
machine # [    8.084872] whoogle-search[734]: During handling of the above exception, another exception occurred:
machine # [    8.086679] whoogle-search[734]: Traceback (most recent call last):
machine # [    8.088172] whoogle-search[734]:   File "/nix/store/27vh1wp127b0aw7k1yxq3bpvamx97zj6-python3.10-requests-2.29.0/lib/python3.10/site-packages/requests/adapters.py", line 487, in send
machine # [    8.090292] whoogle-search[734]:     resp = conn.urlopen(
machine # [    8.091775] whoogle-search[734]:   File "/nix/store/nyz4n0vzawbgf86ckrr6hsgvda2d7i6i-python3.10-urllib3-1.26.14/lib/python3.10/site-packages/urllib3/connectionpool.py", line 787, in urlopen
machine # [    8.094480] whoogle-search[734]:     retries = retries.increment(
machine # [    8.095560] whoogle-search[734]:   File "/nix/store/nyz4n0vzawbgf86ckrr6hsgvda2d7i6i-python3.10-urllib3-1.26.14/lib/python3.10/site-packages/urllib3/util/retry.py", line 592, in increment
machine # [    8.097469] whoogle-search[734]:     raise MaxRetryError(_pool, url, error or ResponseError(cause))
machine # [    8.098575] whoogle-search[734]: urllib3.exceptions.MaxRetryError: HTTPSConnectionPool(host='duckduckgo.com', port=443): Max retries exceeded with url: /bang.v255.js (Caused by NewConnectionError('<urllib3.connection.HTTPSConnection object at 0x7fa8e63a7fa0>: Failed to establish a new connection: [Errno -2] Name or service not known'))
machine # [    8.101722] whoogle-search[734]: During handling of the above exception, another exception occurred:
machine # [    8.103320] whoogle-search[734]: Traceback (most recent call last):
machine # [    8.104527] whoogle-search[734]:   File "/nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/lib/python3.10/threading.py", line 1016, in _bootstrap_inner
machine # [    8.107177] whoogle-search[734]:     self.run()
machine # [    8.108402] whoogle-search[734]:   File "/nix/store/95cxzy2hpizr23343b8bskl4yacf4b3l-python3-3.10.11/lib/python3.10/threading.py", line 953, in run
machine # [    8.110103] whoogle-search[734]:     self._target(*self._args, **self._kwargs)
machine # [    8.111412] whoogle-search[734]:   File "/nix/store/p31xsan6r13gn0xmnj4h2d85s0px43qh-whoogle-search-0.8.2/lib/python3.10/site-packages/app/utils/bangs.py", line 20, in gen_bangs_json
machine # [    8.114347] whoogle-search[734]:     r = requests.get(DDG_BANGS)
machine # [    8.115445] whoogle-search[734]:   File "/nix/store/27vh1wp127b0aw7k1yxq3bpvamx97zj6-python3.10-requests-2.29.0/lib/python3.10/site-packages/requests/api.py", line 73, in get
machine # [    8.117522] whoogle-search[734]:     return request("get", url, params=params, **kwargs)
machine # [    8.118633] whoogle-search[734]:   File "/nix/store/27vh1wp127b0aw7k1yxq3bpvamx97zj6-python3.10-requests-2.29.0/lib/python3.10/site-packages/requests/api.py", line 59, in request
machine # [    8.120370] whoogle-search[734]:     return session.request(method=method, url=url, **kwargs)
machine # [    8.121847] whoogle-search[734]:   File "/nix/store/27vh1wp127b0aw7k1yxq3bpvamx97zj6-python3.10-requests-2.29.0/lib/python3.10/site-packages/requests/sessions.py", line 587, in request
machine # [    8.127085] whoogle-search[734]:     resp = self.send(prep, **send_kwargs)
machine # [    8.127878] whoogle-search[734]:   File "/nix/store/27vh1wp127b0aw7k1yxq3bpvamx97zj6-python3.10-requests-2.29.0/lib/python3.10/site-packages/requests/sessions.py", line 701, in send
machine # [    8.130347] whoogle-search[734]:     r = adapter.send(request, **kwargs)
machine # [    8.131562] whoogle-search[734]:   File "/nix/store/27vh1wp127b0aw7k1yxq3bpvamx97zj6-python3.10-requests-2.29.0/lib/python3.10/site-packages/requests/adapters.py", line 520, in send
machine # [    8.133338] whoogle-search[734]:     raise ConnectionError(e, request=request)
machine # [    8.134360] whoogle-search[734]: requests.exceptions.ConnectionError: HTTPSConnectionPool(host='duckduckgo.com', port=443): Max retries exceeded with url: /bang.v255.js (Caused by NewConnectionError('<urllib3.connection.HTTPSConnection object at 0x7fa8e63a7fa0>: Failed to establish a new connection: [Errno -2] Name or service not known'))
```
