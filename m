From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zstd is pulling gcc as a runtime dependency causing curl package to be bigger than needed
Date: Fri, 05 May 2023 21:04:50 +0000
Message-ID: <229921.c1536779572@nixpkgs.nixlore.dev>
In-Reply-To: <229921@nixpkgs.nixlore.dev>
References: <229921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229921#issuecomment-1536779572
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin I see, thank you for clarification. Not sure why nix-build -A curl doesn't create ./result symlink to out

but I have verified using

```
nix repl 
Welcome to Nix 2.13.3. Type :? for help.

nix-repl> :l
Added 18958 variables.

nix-repl> :b curl

This derivation produced the following outputs:
  bin -> /nix/store/ql5sal36vkji1z9hq45lcs1pjv6vby5k-curl-8.0.1-bin
  debug -> /nix/store/r8n43f6wsmivd6b2x8j01bf6xk5p8f00-curl-8.0.1-debug
  dev -> /nix/store/msknlmzdydid6ya8r7qbbq12x5kxg79g-curl-8.0.1-dev
  devdoc -> /nix/store/7fq7p9mfm55m7xklr42r0i4jrg6kw92z-curl-8.0.1-devdoc
  man -> /nix/store/46c1zbn3qjsy3lkpdb610b08fddd8ir3-curl-8.0.1-man
  out -> /nix/store/yklzq364x0m0jw9bqaqvbdm11z8x6ndz-curl-8.0.1

nix-repl> 

[nix-shell:~/nixpkgs]$ nix-tree /nix/store/yklzq364x0m0jw9bqaqvbdm11z8x6ndz-curl-8.0.1
```

there is gcc, but only lib, and closure size still 53Mb
