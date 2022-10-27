From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pip broken with strict version check
Date: Thu, 27 Oct 2022 14:09:20 +0000
Message-ID: <198059.c1293583275@nixpkgs.nixlore.dev>
In-Reply-To: <198059@nixpkgs.nixlore.dev>
References: <198059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198059#issuecomment-1293583275
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/9srs642k875z3qdk8glapjycncf2pa51-python3-3.10.7/bin/pip'
```
Seems like pip tries to look for itself in the wrong location. It assumes pip is installed in the same prefix as Python https://github.com/pypa/pip/blob/36a9b365234a0e6608e9304f560d68df7bf85038/src/pip/_internal/utils/entrypoints.py#L49
IMO it shouldn't be strict here with requiring the found executable to exist in the same prefix. Upstream issue.

We could patch this out but upstream needs to be notified of this issue first.
