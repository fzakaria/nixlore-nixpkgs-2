From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openalSoft: 1.21.1 -> 1.22.0
Date: Fri, 03 Jun 2022 16:58:14 +0000
Message-ID: <170535.c1146178982@nixpkgs.nixlore.dev>
In-Reply-To: <170535@nixpkgs.nixlore.dev>
References: <170535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170535#issuecomment-1146178982
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh btw, this broke cross-compilation for openal-soft, possibly due to some issues in pipewire:

```
/nix/store/npg4vm4f0fzpy1lj24ww2l6sqqksrk4r-pipewire-aarch64-unknown-linux-gnu-0.3.51-dev/include/spa-0.2/spa/utils/json.h: In function 'char* spa_json_format_float(char*, int, float)':
/nix/store/npg4vm4f0fzpy1lj24ww2l6sqqksrk4r-pipewire-aarch64-unknown-linux-gnu-0.3.51-dev/include/spa-0.2/spa/utils/json.h:263:20: error: 'isnormal' was not declared in this scope; did you mean 'std::isnormal'?
  263 |  if (SPA_UNLIKELY(!isnormal(val))) {
      |                    ^~~~~~~~
/nix/store/npg4vm4f0fzpy1lj24ww2l6sqqksrk4r-pipewire-aarch64-unknown-linux-gnu-0.3.51-dev/include/spa-0.2/spa/utils/defs.h:244:46: note: in definition of macro 'SPA_UNLIKELY'
  244 | #define SPA_UNLIKELY(x) (__builtin_expect(!!(x),0))
```

I'll probably look into this later, but just wanted to note it here. Not sure what the solution should be and why it's happening.
