From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyopenssl fails to build on aarch64-darwin
Date: Fri, 24 Jun 2022 09:20:27 +0000
Message-ID: <175875.c1165379982@nixpkgs.nixlore.dev>
In-Reply-To: <175875@nixpkgs.nixlore.dev>
References: <175875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175875#issuecomment-1165379982
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You allow broken (`NIXPKGS_ALLOW_BROKEN=1`) and if it builds, it builds

---

Edit:

if it's the test that are the issue then you can do `.overrideAttrs (_: { doCheck = false; })`, in order to override the python package you'll be looking at something along these lines:

```
python-patched = prev.python310.override {
  packageOverrides = python-self: python-super: {
    pyopenssl = python-super.pyopenssl.overrideAttrs (_: { doCheck = false; });
  };
};
```
