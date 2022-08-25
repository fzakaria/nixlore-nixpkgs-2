From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] glib: fix tests
Date: Thu, 25 Aug 2022 09:09:18 +0000
Message-ID: <188202.c1226994081@nixpkgs.nixlore.dev>
In-Reply-To: <188202@nixpkgs.nixlore.dev>
References: <188202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188202#issuecomment-1226994081
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could use the `finalAttrs.finalPackage` trick to add a `passthru.tests.withChecks` which would allow you to call it more easily (and perhaps make it more likely for people to try it)

How would I do that?  I tried

```
    tests.withChecks = finalAttrs.finalPackage.override { doCheck = true; };
```

But this doesn't work because `finalPackage` is not overridable.
