From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: aioboto3
Date: Sun, 06 Mar 2022 01:57:08 +0000
Message-ID: <162953.c1059875429@nixpkgs.nixlore.dev>
In-Reply-To: <162953@nixpkgs.nixlore.dev>
References: <162953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162953#issuecomment-1059875429
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the dependencies might be a little too restrictive. aiobotocore must be 2.1.0 (nixpkgs master has 2.1.1, easy to fix with sed) but boto3 and botocore must be:
```
boto3 = {version = ">=1.20.24,<1.20.25", optional = true, markers = "extra == \"boto3\""}
botocore = ">=1.23.24,<1.23.25"
```
which feels way to restrictive. Might ask upstream about options.
