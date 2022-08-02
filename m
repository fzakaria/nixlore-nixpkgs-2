From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Tue, 02 Aug 2022 08:14:37 +0000
Message-ID: <170215.c1202164709@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#issuecomment-1202164709
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I tried testing this PR with my config for my PPC64 big-endian acquisition cards, and gcc fails to build with this error:

```
configure: error: Configuration option --with-long-double-format is only supported if the default cpu is power7 or newer
```

Which makes me really sad.

I have this as a cross system:

```nix
{
  gcc = {
    abi = "elfv2";
    cpu = "e6500";
  };
}
```

I think if we want to enable this, could it be a configurable option? Or is it too complicated due to the conditional patching of downstream packages?
