From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.treq: fix aarch64-darwin
Date: Mon, 09 May 2022 19:06:32 +0000
Message-ID: <172117.c1121469655@nixpkgs.nixlore.dev>
In-Reply-To: <172117@nixpkgs.nixlore.dev>
References: <172117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172117#issuecomment-1121469655
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It gets jucier:

```
Traceback (most recent call last):
  File "/nix/store/b6p7rx3x8mgznmjwfp7qz101f0rvg4j3-python3.9-treq-22.2.0/lib/python3.9/site-packages/treq/test/test_api.py", line 122, in test_post_json_with_data
    treq.post(
  File "/nix/store/b6p7rx3x8mgznmjwfp7qz101f0rvg4j3-python3.9-treq-22.2.0/lib/python3.9/site-packages/treq/api.py", line 32, in post
    return _client(kwargs).post(url, data=data, _stacklevel=4, **kwargs)
  File "/nix/store/b6p7rx3x8mgznmjwfp7qz101f0rvg4j3-python3.9-treq-22.2.0/lib/python3.9/site-packages/treq/client.py", line 182, in post
    return self.request('POST', url, data=data, **kwargs)
  File "/nix/store/b6p7rx3x8mgznmjwfp7qz101f0rvg4j3-python3.9-treq-22.2.0/lib/python3.9/site-packages/treq/client.py", line 267, in request
    d = wrapped_agent.request(
  File "/nix/store/kvfl93xys8h8jyvkr1vnr511wjx2xhci-python3.9-Twisted-22.4.0/lib/python3.9/site-packages/twisted/web/client.py", line 1480, in request
    deferred = self._agent.request(method, uri, headers, bodyProducer)
  File "/nix/store/kvfl93xys8h8jyvkr1vnr511wjx2xhci-python3.9-Twisted-22.4.0/lib/python3.9/site-packages/twisted/web/client.py", line 1573, in request
    deferred = self._agent.request(method, uri, headers, bodyProducer)
  File "/nix/store/kvfl93xys8h8jyvkr1vnr511wjx2xhci-python3.9-Twisted-22.4.0/lib/python3.9/site-packages/twisted/web/client.py", line 1352, in request
    d = self._agent.request(method, uri, headers, bodyProducer)
  File "/nix/store/kvfl93xys8h8jyvkr1vnr511wjx2xhci-python3.9-Twisted-22.4.0/lib/python3.9/site-packages/twisted/web/client.py", line 1148, in request
    endpoint = self._getEndpoint(parsedURI)
  File "/nix/store/kvfl93xys8h8jyvkr1vnr511wjx2xhci-python3.9-Twisted-22.4.0/lib/python3.9/site-packages/twisted/web/client.py", line 1132, in _getEndpoint
    return self._endpointFactory.endpointForURI(uri)
  File "/nix/store/kvfl93xys8h8jyvkr1vnr511wjx2xhci-python3.9-Twisted-22.4.0/lib/python3.9/site-packages/twisted/web/client.py", line 1003, in endpointForURI
    connectionCreator = self._policyForHTTPS.creatorForNetloc(
  File "/nix/store/kvfl93xys8h8jyvkr1vnr511wjx2xhci-python3.9-Twisted-22.4.0/lib/python3.9/site-packages/twisted/web/client.py", line 359, in creatorForNetloc
    return optionsForClientTLS(hostname.decode("ascii"), trustRoot=self._trustRoot)
  File "/nix/store/kvfl93xys8h8jyvkr1vnr511wjx2xhci-python3.9-Twisted-22.4.0/lib/python3.9/site-packages/twisted/internet/_sslverify.py", line 1258, in optionsForClientTLS
    return ClientTLSOptions(hostname, certificateOptions.getContext())
  File "/nix/store/kvfl93xys8h8jyvkr1vnr511wjx2xhci-python3.9-Twisted-22.4.0/lib/python3.9/site-packages/twisted/internet/_sslverify.py", line 1632, in getContext
    self._context = self._makeContext()
  File "/nix/store/kvfl93xys8h8jyvkr1vnr511wjx2xhci-python3.9-Twisted-22.4.0/lib/python3.9/site-packages/twisted/internet/_sslverify.py", line 1663, in _makeContext
    ctx.set_verify(verifyFlags, _verifyCallback)
  File "/nix/store/ca7yzmhwyy8srbfcblharn1ay205x4dl-python3.9-pyopenssl-22.0.0/lib/python3.9/site-packages/OpenSSL/SSL.py", line 1128, in set_verify
    self._verify_helper = _VerifyHelper(callback)
  File "/nix/store/ca7yzmhwyy8srbfcblharn1ay205x4dl-python3.9-pyopenssl-22.0.0/lib/python3.9/site-packages/OpenSSL/SSL.py", line 359, in __init__
    self.callback = _ffi.callback(
builtins.MemoryError: Cannot allocate write+execute memory for ffi.callback(). You might be running on a system that prevents this. For more information, see https://cffi.readthedocs.io/en/latest/using.html#callbacks
```
