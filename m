From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/pam: use structured settings for PAM configuration
Date: Tue, 01 Dec 2020 22:08:41 +0000
Message-ID: <105098.c736851233@nixpkgs.nixlore.dev>
In-Reply-To: <105098@nixpkgs.nixlore.dev>
References: <105098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105098#issuecomment-736851233
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> >  I think supporting nested rules via nix expressions is useful, because substack has semantic meaning that can't be emulated otherwise.
>
> What about creating another PAM service that you then use in your substack?

I'm not sure I follow here. The substack entries could refer to another services rules like this, but I'm not sure that's what you mean...

```
security.pam.services.foo.entries = {
  auth = [{
    control = "substack";
    entries = security.pam.services.bar.entries.auth;
  }]
}
```

The actual file containing the rules will be a store path, not a service path in `/etc/pam.d`.
