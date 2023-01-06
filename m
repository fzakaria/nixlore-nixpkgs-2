From: "tricktron" <tricktron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avalanchego: init at 1.9.7
Date: Fri, 06 Jan 2023 09:44:59 +0000
Message-ID: <208376.c1373406291@nixpkgs.nixlore.dev>
In-Reply-To: <208376@nixpkgs.nixlore.dev>
References: <208376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208376#issuecomment-1373406291
X-GitHub-Login: tricktron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@urandom2 This fails on darwin with:
```console
# github.com/zondax/hid
In file included from ../go/pkg/mod/github.com/zondax/hid@v0.9.1-0.20220302062450-5552068d2266/hid_enabled.go:38:
./hidapi/mac/hid.c:693:34: error: use of undeclared identifier 'kIOMainPortDefault'
        entry = IORegistryEntryFromPath(kIOMainPortDefault, path);
                                        ^
1 error generated.
```
First of all, we need to include the `IOKit` framework because the `kIOMainPortDefault` originates from there. Unfortunately, the current version of github.com/zondax/hid@v0.9.1-0.20220302062450-5552068d2266 uses a constant which is only available on sdk 12.0 and nixpkgs is only on sdk 11.0.

However, the following pr https://github.com/Zondax/hid/pull/8 replaces the constant with null, which makes the code work for sdk < 12.0.

So you only need to get upstream to update the Zondax/hid dependency with `go get github.com/zondax/hid` so that the fix is included and it builds fine. I tested this with my avalanchego fork: https://github.com/tricktron/avalanchego/tree/f-update-zondax-hid.

I already opened a pr upstream: https://github.com/ava-labs/avalanchego/pull/1194.
