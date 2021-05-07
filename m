From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.runway-python: fix build, enable tests
Date: Fri, 07 May 2021 18:34:23 +0000
Message-ID: <122076.r654757063@nixpkgs.nixlore.dev>
In-Reply-To: <122076@nixpkgs.nixlore.dev>
References: <122076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122076#pullrequestreview-654757063
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get some python39 errors, but they look like upstream issues:

```
    def deserialize(self, value):
        try:
            image = value[value.find(",")+1:]
>           image = base64.decodestring(image.encode('utf8'))
E           AttributeError: module 'base64' has no attribute 'decodestring'
```
