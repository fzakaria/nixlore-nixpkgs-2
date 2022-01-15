From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: outsource component tests
Date: Sat, 15 Jan 2022 13:27:40 +0000
Message-ID: <155060.c1013682367@nixpkgs.nixlore.dev>
In-Reply-To: <155060@nixpkgs.nixlore.dev>
References: <155060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155060#issuecomment-1013682367
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Devolo and glances both fail due API incompatibility with cryptography.

```py
  >           return callback(request=request, extensions=request.extensions)
  E           TypeError: raise_type_error() got an unexpected keyword argument 'extensions'
  
  /nix/store/adqkkd6qvb78cdnq4v9f8df7zyd3g1m2-python3.9-pytest-httpx-0.15.0/lib/python3.9/site-packages/pytest_httpx/_httpx_mock.py:178: TypeError
```

I believe this was fixed in #154966, so we'd need a rebase here.
