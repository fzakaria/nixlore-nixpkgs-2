From: "Eliot00" <Eliot00@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: vimPlugins.everforest
Date: Tue, 01 Mar 2022 05:50:19 +0000
Message-ID: <162053.c1055047201@nixpkgs.nixlore.dev>
In-Reply-To: <162053@nixpkgs.nixlore.dev>
References: <162053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162053#issuecomment-1055047201
X-GitHub-Login: Eliot00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> try `./update.py --add "sainnhe/everforest" --proc=1` on master. There is a problem with surround.nvim on unstable.

some tests failed
```console
=================================== FAILURES ===================================
____________________________ test_connection_close _____________________________
tests/test_other.py:163: in test_connection_close
    http.request(uri, "GET")  # conn2 req1
        c          = <httplib2.HTTPConnectionWithTimeout object at 0x10b6494c0>
        g          = [1, 2]
        handler    = <function test_connection_close.<locals>.handler at 0x10b654280>
        http       = <httplib2.Http object at 0x10b8cff10>
        uri        = 'http://localhost:59233/'
/nix/store/345c3wlswl3srfsd1sy6yq1vfi1hd7p3-python3.9-httplib2-0.20.3/lib/python3.9/site-packages/httplib2/__init__.py:1721: in request
    (response, content) = self._request(
        authority  = 'localhost:59233'
        body       = None
        cached_value = None
        cachekey   = None
        cc         = {}
        conn       = <httplib2.HTTPConnectionWithTimeout object at 0x10b6494c0>
        conn_key   = 'http:localhost:59233'
        connection_type = None
        defrag_uri = 'http://localhost:59233/'
        headers    = {'accept-encoding': 'gzip, deflate', 'user-agent': 'Python-httplib2/0.20.3 (gzip)'}
        info       = <email.message.Message object at 0x10b649820>
        is_timeout = False
        method     = 'GET'
        redirections = 5
        request_uri = '/'
        scheme     = 'http'
        self       = <httplib2.Http object at 0x10b8cff10>
        uri        = 'http://localhost:59233/'
/nix/store/345c3wlswl3srfsd1sy6yq1vfi1hd7p3-python3.9-httplib2-0.20.3/lib/python3.9/site-packages/httplib2/__init__.py:1441: in _request
    (response, content) = self._conn_request(conn, request_uri, method, body, headers)
        absolute_uri = 'http://localhost:59233/'
        auth       = None
        auths      = []
        body       = None
        cachekey   = None
        conn       = <httplib2.HTTPConnectionWithTimeout object at 0x10b6494c0>
        headers    = {'accept-encoding': 'gzip, deflate', 'user-agent': 'Python-httplib2/0.20.3 (gzip)'}
        host       = 'localhost:59233'
        method     = 'GET'
        redirections = 5
        request_uri = '/'
        self       = <httplib2.Http object at 0x10b8cff10>
/nix/store/345c3wlswl3srfsd1sy6yq1vfi1hd7p3-python3.9-httplib2-0.20.3/lib/python3.9/site-packages/httplib2/__init__.py:1393: in _conn_request
    response = conn.getresponse()
        body       = None
        conn       = <httplib2.HTTPConnectionWithTimeout object at 0x10b6494c0>
        headers    = {'accept-encoding': 'gzip, deflate', 'user-agent': 'Python-httplib2/0.20.3 (gzip)'}
        i          = 1
        method     = 'GET'
        request_uri = '/'
        seen_bad_status_line = False
        self       = <httplib2.Http object at 0x10b8cff10>
/nix/store/z740mapbgfi953b61jx72c0jy3phfcy8-python3-3.9.10/lib/python3.9/http/client.py:1377: in getresponse
    response.begin()
        response   = <http.client.HTTPResponse object at 0x10b6495b0>
        self       = <httplib2.HTTPConnectionWithTimeout object at 0x10b6494c0>
/nix/store/z740mapbgfi953b61jx72c0jy3phfcy8-python3-3.9.10/lib/python3.9/http/client.py:320: in begin
    version, status, reason = self._read_status()
        self       = <http.client.HTTPResponse object at 0x10b6495b0>
/nix/store/z740mapbgfi953b61jx72c0jy3phfcy8-python3-3.9.10/lib/python3.9/http/client.py:281: in _read_status
    line = str(self.fp.readline(_MAXLINE + 1), "iso-8859-1")
        self       = <http.client.HTTPResponse object at 0x10b6495b0>
/nix/store/z740mapbgfi953b61jx72c0jy3phfcy8-python3-3.9.10/lib/python3.9/socket.py:704: in readinto
    return self._sock.recv_into(b)
E   ConnectionResetError: [Errno 54] Connection reset by peer
        b          = <memory at 0x10b70bf40>
        self       = <socket.SocketIO object at 0x10b649700>
=========================== short test summary info ============================
SKIPPED [1] tests/test_http.py:524: was commented in legacy code
SKIPPED [1] tests/test_http.py:240: FIXME: timeout on CI py27 and pypy, works elsewhere
SKIPPED [1] tests/test_http.py:382: FIXME: timeout on CI py27 and pypy, works elsewhere
SKIPPED [1] tests/test_cache.py:48: was commented in legacy code
SKIPPED [4] tests/test_auth.py:249: benchmark disabled by default, set env httplib2_test_bench=1
XFAIL tests/test_http.py::test_get_301_no_redirect
  FIXME: 301 cache works only with follow_redirects, should work regardless
XPASS tests/test_other.py::test_timeout_global FIXME: for unknown reason global timeout test fails in Python3 with response 200
FAILED tests/test_other.py::test_connection_close - ConnectionResetError: [Er...
= 1 failed, 478 passed, 8 skipped, 2 deselected, 1 xfailed, 1 xpassed in 11.69s =
error: builder for '/nix/store/nvvvkrw03635cpnf7mzxdwynkpnhyba4-python3.9-httplib2-0.20.3.drv' failed with exit code 1;
       last 10 log lines:
       > SKIPPED [1] tests/test_http.py:524: was commented in legacy code
       > SKIPPED [1] tests/test_http.py:240: FIXME: timeout on CI py27 and pypy, works elsewhere
       > SKIPPED [1] tests/test_http.py:382: FIXME: timeout on CI py27 and pypy, works elsewhere
       > SKIPPED [1] tests/test_cache.py:48: was commented in legacy code
       > SKIPPED [4] tests/test_auth.py:249: benchmark disabled by default, set env httplib2_test_bench=1
       > XFAIL tests/test_http.py::test_get_301_no_redirect
       >   FIXME: 301 cache works only with follow_redirects, should work regardless
       > XPASS tests/test_other.py::test_timeout_global FIXME: for unknown reason global timeout test fails in Python3 with response 200
       > FAILED tests/test_other.py::test_connection_close - ConnectionResetError: [Er...
       > = 1 failed, 478 passed, 8 skipped, 2 deselected, 1 xfailed, 1 xpassed in 11.69s =
       For full logs, run 'nix log /nix/store/nvvvkrw03635cpnf7mzxdwynkpnhyba4-python3.9-httplib2-0.20.3.drv'.
error: 1 dependencies of derivation '/nix/store/9sl39h5pzg0zlg84q3gmr6cc0cmijibf-python3.9-launchpadlib-1.10.16.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6azw97hp1xa7ird3gmkffx98n0xsx3rs-python3.9-breezy-3.2.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/y1rx7dh1xqmsf4df26sbf7nm3yw7aq4v-nix-prefetch-bzr.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jfck12ppd7nkzapqjnyjpnmim3kbnpfl-nix-prefetch-scripts.drv' failed to build
```
