From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to use p11-kit for pkcs#11 modules
Date: Sat, 07 May 2022 19:11:49 +0000
Message-ID: <171978.c1120267635@nixpkgs.nixlore.dev>
In-Reply-To: <171978@nixpkgs.nixlore.dev>
References: <171978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171978#issuecomment-1120267635
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox needs to be convinced to use `p11-kit-proxy` by running a command like this:

```
modutil -add p11-kit-proxy -libfile ${p11-kit}/lib/p11-kit-proxy.so -dbdir ~/.mozilla/firefox/*.default
```

I was also able to accomplish the same by making use of `extraPolciies` when overriding the `firefox` package:

```
        extraPolicies = {
          SecurityDevices.p11-kit-proxy = "${pkgs.p11-kit}/lib/p11-kit-proxy.so";
        };
```
