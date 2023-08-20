From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] sourcehut: update all component; lots of fixes
Date: Sun, 20 Aug 2023 00:48:35 +0000
Message-ID: <245394.c1685142454@nixpkgs.nixlore.dev>
In-Reply-To: <245394@nixpkgs.nixlore.dev>
References: <245394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245394#issuecomment-1685142454
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Time for another status report.

The modification to `image.nix` has been proposed upstream in [patch 43741](https://lists.sr.ht/~sircmpwn/sr.ht-dev/patches/43741). If it passes, we won't need to define the NixOS image ourselves.

As for the long stack trace generated while trying to submit build manifests, I might have found a related patch in [patches/redis-socket/core/0001-Fix-Unix-socket-support-in-RedisQueueCollector.patch](https://github.com/NixOS/nixpkgs/blob/0b6f3e17dda02c9cf1e8edc6e411ba37093f09e2/pkgs/applications/version-management/sourcehut/patches/redis-socket/core/0001-Fix-Unix-socket-support-in-RedisQueueCollector.patch) that is worth a look, I think. I will try to do that either tomorrow or soon after.

Then, I decided to try out `paste`, which should be a rather simple service to setup and run. Turns out it doesn't work out of the box. The web UI is OK, but as soon as you try to create a paste, the following appears in the log:
```
gunicorn[24498]: [2023-08-19 17:27:36,708] ERROR in app: Exception on /new-paste [POST]
gunicorn[24498]: Traceback (most recent call last):
gunicorn[24498]:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/urllib3/connection.py", line 174, in _new_conn
gunicorn[24498]:     conn = connection.create_connection(
gunicorn[24498]:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/urllib3/util/connection.py", line 95, in create_connection
gunicorn[24498]:     raise err
gunicorn[24498]:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/urllib3/util/connection.py", line 85, in create_connection
gunicorn[24498]:     sock.connect(sa)
gunicorn[24498]: ConnectionRefusedError: [Errno 111] Connection refused
gunicorn[24498]: During handling of the above exception, another exception occurred:
gunicorn[24498]: Traceback (most recent call last):
gunicorn[24498]:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/urllib3/connectionpool.py", line 703, in urlopen
gunicorn[24498]:     httplib_response = self._make_request(
gunicorn[24498]:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/urllib3/connectionpool.py", line 398, in _make_request
gunicorn[24498]:     conn.request(method, url, **httplib_request_kw)
gunicorn[24498]:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/urllib3/connection.py", line 239, in request
gunicorn[24498]:     super(HTTPConnection, self).request(method, url, body=body, headers=headers)
gunicorn[24498]:   File "/nix/store/9c03r86hcdn43dm3hsgjirifvyzfkhwh-python3-3.10.12/lib/python3.10/http/client.py", line 1283, in request
gunicorn[24498]:     self._send_request(method, url, body, headers, encode_chunked)
gunicorn[24498]:   File "/nix/store/9c03r86hcdn43dm3hsgjirifvyzfkhwh-python3-3.10.12/lib/python3.10/http/client.py", line 1329, in _send_request
gunicorn[24498]:     self.endheaders(body, encode_chunked=encode_chunked)
gunicorn[24498]:   File "/nix/store/9c03r86hcdn43dm3hsgjirifvyzfkhwh-python3-3.10.12/lib/python3.10/http/client.py", line 1278, in endheaders
gunicorn[24498]:     self._send_output(message_body, encode_chunked=encode_chunked)
gunicorn[24498]:   File "/nix/store/9c03r86hcdn43dm3hsgjirifvyzfkhwh-python3-3.10.12/lib/python3.10/http/client.py", line 1038, in _send_output
gunicorn[24498]:     self.send(msg)
gunicorn[24498]:   File "/nix/store/9c03r86hcdn43dm3hsgjirifvyzfkhwh-python3-3.10.12/lib/python3.10/http/client.py", line 976, in send
gunicorn[24498]:     self.connect()
gunicorn[24498]:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/urllib3/connection.py", line 205, in connect
gunicorn[24498]:     conn = self._new_conn()
gunicorn[24498]:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/urllib3/connection.py", line 186, in _new_conn
gunicorn[24498]:     raise NewConnectionError(
gunicorn[24498]: urllib3.exceptions.NewConnectionError: <urllib3.connection.HTTPConnection object at 0x7fa75f184430>: Failed to establish a new connection: [Errno 111] Connection refused
gunicorn[24498]: During handling of the above exception, another exception occurred:
gunicorn[24498]: Traceback (most recent call last):
gunicorn[24498]:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/requests/adapters.py", line 486, in send
gunicorn[24498]:     resp = conn.urlopen(
gunicorn[24498]:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/urllib3/connectionpool.py", line 787, in urlopen
gunicorn[24498]:     retries = retries.increment(
gunicorn[24498]:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/urllib3/util/retry.py", line 592, in increment
gunicorn[24498]:     raise MaxRetryError(_pool, url, error or ResponseError(cause))
gunicorn[24498]: urllib3.exceptions.MaxRetryError: HTTPConnectionPool(host='localhost', port=5111): Max retries exceeded with url: /query (Caused by NewConnectionError('<urllib3.connection.HTTPConnection object at 0x7fa75f184430>: Failed to establish a new connection: [Errno 111] Connection refused'))
gunicorn[24498]: During handling of the above exception, another exception occurred:
gunicorn[24498]: Traceback (most recent call last):
gunicorn[24498]:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/flask/app.py", line 2529, in wsgi_app
gunicorn[24498]:     response = self.full_dispatch_request()
gunicorn[24498]:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/flask/app.py", line 1825, in full_dispatch_request
gunicorn[24498]:     rv = self.handle_user_exception(e)
gunicorn[24498]:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/flask/app.py", line 1823, in full_dispatch_request
gunicorn[24498]:     rv = self.dispatch_request()
gunicorn[24498]:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/flask/app.py", line 1799, in dispatch_request
gunicorn[24498]:     return self.ensure_sync(self.view_functions[rule.endpoint])(**view_args)
gunicorn[24498]:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/srht/oauth/__init__.py", line 43, in wrapper
gunicorn[24498]:     return f(*args, **kwargs)
gunicorn[24498]:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/pastesrht/blueprints/public.py", line 96, in new_paste_POST
gunicorn[24498]:     paste_id = create_paste(valid, files, visibility)
gunicorn[24498]:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/pastesrht/blueprints/public.py", line 45, in create_paste
gunicorn[24498]:     resp = op.execute("paste.sr.ht", valid=valid)
gunicorn[24498]:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/srht/graphql/client.py", line 79, in execute
gunicorn[24498]:     r = requests.post(f"{origin}/query",
gunicorn[24498]:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/requests/api.py", line 115, in post
gunicorn[24498]:     return request("post", url, data=data, json=json, **kwargs)
gunicorn[24498]:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/requests/api.py", line 59, in request
gunicorn[24498]:     return session.request(method=method, url=url, **kwargs)
gunicorn[24498]:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/requests/sessions.py", line 589, in request
gunicorn[24498]:     resp = self.send(prep, **send_kwargs)
gunicorn[24498]:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/requests/sessions.py", line 703, in send
gunicorn[24498]:     r = adapter.send(request, **kwargs)
gunicorn[24498]:   File "/nix/store/gsx7dnmci82zr5m2ymh8z3mhzm64q5z4-python3-3.10.12-env/lib/python3.10/site-packages/requests/adapters.py", line 519, in send
gunicorn[24498]:     raise ConnectionError(e, request=request)
gunicorn[24498]: requests.exceptions.ConnectionError: HTTPConnectionPool(host='localhost', port=5111): Max retries exceeded with url: /query (Caused by NewConnectionError('<urllib3.connection.HTTPConnection object at 0x7fa75f184430>: Failed to establish a new connection: [Errno 111] Connection refused'))
```
The cause behind this failure is that `paste` tries to contact its API backend, which, for some reason, doesn't exist. Apparently, `pastesrht` has been packaged incorrectly, as the `buildGoModule` for its API component is absent, resulting in a half-baked package. The fix is trivial, as the other services give plenty of examples on how to compile these hybrid Python/Go packages correctly.

This defect could have been caught by a simple test waiting for a socket to appear on the API port, so I suggest we add something along those lines to verify that these backend components are actually up and running. I guess very few people self-host their pastebins on NixOS machines...
