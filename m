From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seexpr: 2.11 -> 3.0.1
Date: Tue, 16 Nov 2021 21:48:51 +0000
Message-ID: <146264.c970708767@nixpkgs.nixlore.dev>
In-Reply-To: <146264@nixpkgs.nixlore.dev>
References: <146264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146264#issuecomment-970708767
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
cmakeFlags = [ "-DENABLE_SSE4=OFF" ];
```

Fixes things on aarch64. TBH you may as well set it universally, because we can't guarantee the target system will have sse4 (I think our compiler wrappers might strip the sse4 enablement anyway)
