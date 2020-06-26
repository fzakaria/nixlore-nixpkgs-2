From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pythonPackages.cassandra-driver broken
Date: Fri, 26 Jun 2020 09:05:16 +0000
Message-ID: <91570.c650074101@nixpkgs.nixlore.dev>
In-Reply-To: <91570@nixpkgs.nixlore.dev>
References: <91570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91570#issuecomment-650074101
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I nearly have the PR done, but it seems like the tests cannot be executed because they're deleted before the checkPhase:

```
  Finished executing pythonRemoveTestsDir
  running install tests
  ============================= test session starts ==============================
  platform linux -- Python 3.7.7, pytest-5.4.3, py-1.8.1, pluggy-0.13.1
  rootdir: /build/cassandra-driver-3.24.0
  collected 0 items                                                              
  
  ============================ no tests ran in 0.01s =============================
  ERROR: file not found: tests/unit
```

How do I handle this correctly?
