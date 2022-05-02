From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.preprocess-cancellation: fix build
Date: Mon, 02 May 2022 19:01:22 +0000
Message-ID: <171200.c1115251973@nixpkgs.nixlore.dev>
In-Reply-To: <171200@nixpkgs.nixlore.dev>
References: <171200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171200#issuecomment-1115251973
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I honestly don't understand what the problem is: https://github.com/kageurufu/cancelobject-preprocessor/blob/8f717dc1595638338ba41f37ee99a2946ee48751/pyproject.toml#L3

It's Poetry-specific metadata, not PEP 621 metadata read by setuptools. Add the following to `pyproject.toml` and it results in `preprocess_cancellation-0.2.0.dist-info`:

```
[project]
name = "preprocess_cancellation"
version = "0.2.0"
```
