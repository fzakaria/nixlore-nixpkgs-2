From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.twisted: remove pyOpenSSL checkInput on aarch64-darwin
Date: Tue, 05 Jul 2022 16:01:47 +0000
Message-ID: <180234.c1175227704@nixpkgs.nixlore.dev>
In-Reply-To: <180234@nixpkgs.nixlore.dev>
References: <180234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180234#issuecomment-1175227704
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am in favor of this way to handle the pyopenssl issue. The same could be done to urllib3 as well:

```nix
  propagatedBuildInputs = passthru.optional-dependencies.brotli
    ++ passthru.optional-dependencies.secure;
  passthru.optional-dependencies = {
    brotli = if isPyPy then [ brotlicffi ] else [ brotli ];
    secure = [ certifi cryptography idna pyopenssl ];
    socks = [ pysocks ];
  };
```
