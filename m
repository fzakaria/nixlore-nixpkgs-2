From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.mypy-boto3-s3: 1.28.3.post2 -> 1.28.8
Date: Sat, 22 Jul 2023 21:38:32 +0000
Message-ID: <244898.r1542149330@nixpkgs.nixlore.dev>
In-Reply-To: <244898@nixpkgs.nixlore.dev>
References: <244898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244898#pullrequestreview-1542149330
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This LGTM!

Not necessary in this PR, but as an area for future improvement, I was looking at these packages earlier for a separate reason and found that they only seem to require `typing-extensions` for Python versions < 3.9. From its setup.py:
```
install_requires=[
    'typing-extensions>=4.1.0; python_version<"3.9"',
],
```
and indeed code seems to do:
```
if sys.version_info >= (3, 9):
    from typing import Literal
else:
    from typing_extensions import Literal
```
`boto3` and `botocore` are still required even though they are not specified.

Reviewed-by: tjni <tjni@users.noreply.github.com>
