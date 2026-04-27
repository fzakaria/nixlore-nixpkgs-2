From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: deprecate format and default to pyproject
Date: Mon, 27 Apr 2026 03:16:03 +0000
Message-ID: <253154.c4323906741@nixpkgs.nixlore.dev>
In-Reply-To: <253154@nixpkgs.nixlore.dev>
References: <253154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253154#issuecomment-4323906741
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sigmanificient A lot of those are actually duplicates. It's just the same package popping up in multiple Python package sets.

You can deduplicate it by:
```python
import urllib3

resp = urllib3.request("GET", "https://gist.githubusercontent.com/Sigmanificient/edc5890f597515e328333e91334a3e84/raw/afcb5617e724d4e29b4063b382ca45cb4b3c1ddf")
for pkg in sorted(set([re.sub(r"python3[0-9]+Packages", "python3Packages", l) for l in resp.data.decode().split("\n") if l])):
    print(pkg)
```
which results in 2588 instances.
