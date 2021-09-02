From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2 build fails on nixpkgs-unstable on Darwin
Date: Thu, 02 Sep 2021 02:41:44 +0000
Message-ID: <136214.c911066244@nixpkgs.nixlore.dev>
In-Reply-To: <136214@nixpkgs.nixlore.dev>
References: <136214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136214#issuecomment-911066244
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly just running the first test failure from the logs by itself seems to pass. I wonder if there's some parallelism, race condition, or resource issue.

Changed the arg to `run()` in `scripts/ci/run-tests` to:

```python
run('nosetests --with-coverage --cover-erase --cover-package awscli '
    '--traverse-namespace --with-xunit --cover-xml -v functional/s3/test_sync_command.py:TestSyncWithCRTClient.test_download_sync_using_crt_client')
```

And it passes:
```
running install tests
test_download_sync_using_crt_client (tests.functional.s3.test_sync_command.TestSyncWithCRTClient) ... ok
```
