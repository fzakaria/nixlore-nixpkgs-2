From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sentry-sdk: 1.4.3 -> 1.5.0
Date: Thu, 09 Dec 2021 15:51:05 +0000
Message-ID: <146466.c989977911@nixpkgs.nixlore.dev>
In-Reply-To: <146466@nixpkgs.nixlore.dev>
References: <146466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146466#issuecomment-989977911
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am seeing some test failures in `test_rq.py`, such as:

```
=================================== FAILURES ===================================
__________________________________ test_basic __________________________________
tests/integrations/rq/test_rq.py:50: in test_basic
    queue.enqueue(crashing_job, foo=42)
/nix/store/2dx7v83fi90jkw8xkfvwjn6p47mjdc9s-python3.8-rq-1.10.1/lib/python3.8/site-packages/rq/queue.py:508: in enqueue
    return self.enqueue_call(
/nix/store/2dx7v83fi90jkw8xkfvwjn6p47mjdc9s-python3.8-rq-1.10.1/lib/python3.8/site-packages/rq/queue.py:406: in enqueue_call
    return self.enqueue_job(job, pipeline=pipeline, at_front=at_front)
sentry_sdk/integrations/rq.py:107: in sentry_patched_enqueue_job
    return old_enqueue_job(self, job, **kwargs)
/nix/store/2dx7v83fi90jkw8xkfvwjn6p47mjdc9s-python3.8-rq-1.10.1/lib/python3.8/site-packages/rq/queue.py:566: in enqueue_job
    job.save(pipeline=pipe)
/nix/store/2dx7v83fi90jkw8xkfvwjn6p47mjdc9s-python3.8-rq-1.10.1/lib/python3.8/site-packages/rq/job.py:663: in save
    if self.get_redis_server_version() >= (4, 0, 0):
/nix/store/dgmp76d54xxb3bka1fph17yz7n8rfkai-python3-3.8.12/lib/python3.8/distutils/version.py:70: in __ge__
    c = self._cmp(other)
/nix/store/dgmp76d54xxb3bka1fph17yz7n8rfkai-python3-3.8.12/lib/python3.8/distutils/version.py:170: in _cmp
    if self.version != other.version:
E   AttributeError: 'tuple' object has no attribute 'version'
```
