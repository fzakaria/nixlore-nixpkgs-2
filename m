From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gccStdenv on Darwin broken (locally?)
Date: Mon, 24 Jul 2023 13:09:03 +0000
Message-ID: <245167.c1647881057@nixpkgs.nixlore.dev>
In-Reply-To: <245167@nixpkgs.nixlore.dev>
References: <245167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245167#issuecomment-1647881057
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I know what the problem is, but it doesn’t make sense to me. The stdenv rework included a change to make use of response files conditional based on the size of `ARG_MAX`. acme-client builds locally for me because I’m on aarch64-darwin (where it’s large enough not to need response files). _However_, if I manually force it to use a response file …

```console
$ NIX_CC_USE_RESPONSE_FILE=1 gcc
ld: unknown option: -fPIC
collect2: error: ld returned 1 exit status
```

If I hack up the cc-wrapper script to put the response file in a file, it works. Does GCC not support response files when they’re created via process substitution?
