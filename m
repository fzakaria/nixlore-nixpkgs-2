From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] services.openssh: remove authorizedKeysCommand*
Date: Sat, 07 Oct 2023 08:57:14 +0000
Message-ID: <215397.c1751656301@nixpkgs.nixlore.dev>
In-Reply-To: <215397@nixpkgs.nixlore.dev>
References: <215397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215397#issuecomment-1751656301
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the kind ping @aanderse! ❤️

This sounds like a case where it's appropriate to not rely on `pkgs.formats`, and instead write a custom, sshd-local format with the exact semantics needed.

I can imagine it looking a bit like this:

```
let
  # Any keys not specified here will be rendered on separate lines
  exceptionalKeyRenderKind = {
    SomeOption = "spaces";
    AnotherOption = "commas";
  };

  generate = ...;
in
...
```

It's of course a bit against the RFC42 spirit, because it makes the module more tied to upstream, but this seems unavoidable. I hope the list of keys that need such special rendering doesn't change often over time!
