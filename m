From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] dependencies of fetchurl are not in the binary cache, causing a lengthy rebuild of coreutils, curl etc
Date: Sun, 07 Mar 2021 20:16:55 +0000
Message-ID: <115299.c792344866@nixpkgs.nixlore.dev>
In-Reply-To: <115299@nixpkgs.nixlore.dev>
References: <115299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115299#issuecomment-792344866
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On second thought, it may be easier to maintain when we create a new attribute with something like
```
fetchurlDependencies = (fetchurl { /* bogus values */ }).overrideDerivation(o: {
  # overrides to turn it back into a regular derivation
})
```

that way it captures all dependencies by default.
