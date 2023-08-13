From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mailmanPackages: update
Date: Sun, 13 Aug 2023 20:56:02 +0000
Message-ID: <248713.c1676460387@nixpkgs.nixlore.dev>
In-Reply-To: <248713@nixpkgs.nixlore.dev>
References: <248713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248713#issuecomment-1676460387
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
The underlying issue is that the `packageOverrides`-mechanism of
`pkgs.python3` doesn't compose, so an optional overlay is manually
applied to the `python3` used for mailman.
```

I am not sure if its related, but when using `packageOverrides` you also need to override `self` for python

eg
```
localPython = python3.override {
      self = localPython;
      packageOverrides = self: super: {
     }
}
```
