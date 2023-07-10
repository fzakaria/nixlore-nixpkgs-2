From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: volta node installed version not working
Date: Mon, 10 Jul 2023 10:36:18 +0000
Message-ID: <242338.c1628679935@nixpkgs.nixlore.dev>
In-Reply-To: <242338@nixpkgs.nixlore.dev>
References: <242338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242338#issuecomment-1628679935
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this on my NixOS machine, obviously. The problem is that Volta downloads the binaries so there's no good way for us to patch them.

I don't know how to fix this but one idea I have is to use `buildFHSEnv` to wrap the shim that Volta creates.

```
❯ tree ~/.volta/ -L 6
/home/fbrs/.volta/
├── bin
│   ├── node -> /nix/store/yrkbqhv7a9m6mbnz9qn1rvfzzm5kr6kp-volta-1.1.1/bin/volta-shim
```

Would it work if we replace the `node` binary here with `buildFHSEnv` so that `~/.volta/bin/node` executes the `volta-shim` in an environment that has `libstdc++.so.6` available?
