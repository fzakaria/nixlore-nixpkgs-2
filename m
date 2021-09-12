From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/security/wrappers: make well-typed
Date: Sun, 12 Sep 2021 19:15:18 +0000
Message-ID: <126289.c917693936@nixpkgs.nixlore.dev>
In-Reply-To: <126289@nixpkgs.nixlore.dev>
References: <126289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126289#issuecomment-917693936
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As a final proposition about the default for owner and group (but current state of the PR is fine by me, feel free to ignore): we can set it to null, and replace null by root except for the combination or (setuid, owner) and (setgid, group). Those must be set explcitely. Possible implementation:

I thought about doing something like this, but now I realised it's better to make all settings mandatory: the least astonishment principle applies here. It's much easier to figure what this module does by looking at
```
wrapper = 
  { setuid = true;
    owner = "root";
    group = "root";
    source = "...";
  };
```
compared to

```
wrapper = 
  { setuid = true;
    owner = "root";
    source = "...";
  };
```
or even worse `wrapper.source = "..."`.

Still, you gave me an idea: we should enforce the mutual exclusivity of `mkSetcapProgram` and `mkSetuidProgram`.
