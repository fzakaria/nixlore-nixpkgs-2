From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailman: uwsgi listen on ipv6
Date: Fri, 17 Jun 2022 18:37:11 +0000
Message-ID: <176878.c1159139150@nixpkgs.nixlore.dev>
In-Reply-To: <176878@nixpkgs.nixlore.dev>
References: <176878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176878#issuecomment-1159139150
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Traceback from the logs:

```
Jun 17 18:05:16 services mailman[1874]: Jun 17 18:05:16 2022 (1874) Exception in "hyperkitty" archiver
Jun 17 18:05:16 services mailman[1874]: Traceback (most recent call last):
Jun 17 18:05:16 services mailman[1874]:   File "/nix/store/0nv76fcznifdwanh6f3nsxh70jhcwgf0-python3-3.9.13-env/lib/python3.9/site-packages/urllib3/connection.py", line 174, i
n _new_conn
Jun 17 18:05:16 services mailman[1874]:     conn = connection.create_connection(
Jun 17 18:05:16 services mailman[1874]:   File "/nix/store/0nv76fcznifdwanh6f3nsxh70jhcwgf0-python3-3.9.13-env/lib/python3.9/site-packages/urllib3/util/connection.py", line 9
5, in create_connection
Jun 17 18:05:16 services mailman[1874]:     raise err
Jun 17 18:05:16 services mailman[1874]:   File "/nix/store/0nv76fcznifdwanh6f3nsxh70jhcwgf0-python3-3.9.13-env/lib/python3.9/site-packages/urllib3/util/connection.py", line 8
5, in create_connection
Jun 17 18:05:16 services mailman[1874]:     sock.connect(sa)
Jun 17 18:05:16 services mailman[1874]: ConnectionRefusedError: [Errno 111] Connection refused
Jun 17 18:05:16 services mailman[1874]: During handling of the above exception, another exception occurred:
Jun 17 18:05:16 services mailman[1874]: Traceback (most recent call last):
Jun 17 18:05:16 services mailman[1874]:   File "/nix/store/0nv76fcznifdwanh6f3nsxh70jhcwgf0-python3-3.9.13-env/lib/python3.9/site-packages/urllib3/connectionpool.py", line 70
3, in urlopen
Jun 17 18:05:16 services mailman[1874]:     httplib_response = self._make_request(
Jun 17 18:05:16 services mailman[1874]:   File "/nix/store/0nv76fcznifdwanh6f3nsxh70jhcwgf0-python3-3.9.13-env/lib/python3.9/site-packages/urllib3/connectionpool.py", line 39
8, in _make_request
Jun 17 18:05:16 services mailman[1874]:     conn.request(method, url, **httplib_request_kw)
Jun 17 18:05:16 services mailman[1874]:   File "/nix/store/0nv76fcznifdwanh6f3nsxh70jhcwgf0-python3-3.9.13-env/lib/python3.9/site-packages/urllib3/connection.py", line 239, i
n request
Jun 17 18:05:16 services mailman[1874]:     super(HTTPConnection, self).request(method, url, body=body, headers=headers)
Jun 17 18:05:16 services mailman[1874]:   File "/nix/store/gwlgfywzqypv91rxw916v81mpzhckdz5-python3-3.9.13/lib/python3.9/http/client.py", line 1285, in request
Jun 17 18:05:16 services mailman[1874]:     self._send_request(method, url, body, headers, encode_chunked)
Jun 17 18:05:16 services mailman[1874]:   File "/nix/store/gwlgfywzqypv91rxw916v81mpzhckdz5-python3-3.9.13/lib/python3.9/http/client.py", line 1331, in _send_request
Jun 17 18:05:16 services mailman[1874]:     self.endheaders(body, encode_chunked=encode_chunked)
Jun 17 18:05:16 services mailman[1874]:   File "/nix/store/gwlgfywzqypv91rxw916v81mpzhckdz5-python3-3.9.13/lib/python3.9/http/client.py", line 1280, in endheaders
Jun 17 18:05:16 services mailman[1874]:     self._send_output(message_body, encode_chunked=encode_chunked)
Jun 17 18:05:16 services mailman[1874]:   File "/nix/store/gwlgfywzqypv91rxw916v81mpzhckdz5-python3-3.9.13/lib/python3.9/http/client.py", line 1040, in _send_output
Jun 17 18:05:16 services mailman[1874]:     self.send(msg)
Jun 17 18:05:16 services mailman[1874]:   File "/nix/store/gwlgfywzqypv91rxw916v81mpzhckdz5-python3-3.9.13/lib/python3.9/http/client.py", line 980, in send
Jun 17 18:05:16 services mailman[1874]:     self.connect()
Jun 17 18:05:16 services mailman[1874]:   File "/nix/store/0nv76fcznifdwanh6f3nsxh70jhcwgf0-python3-3.9.13-env/lib/python3.9/site-packages/urllib3/connection.py", line 205, i
n connect
Jun 17 18:05:16 services mailman[1874]:     conn = self._new_conn()
[---CUT---]
```

I am however unable to reproduce this consistently.
