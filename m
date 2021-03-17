From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discourse: Add package and NixOS module
Date: Wed, 17 Mar 2021 11:24:25 +0000
Message-ID: <116074.c801005439@nixpkgs.nixlore.dev>
In-Reply-To: <116074@nixpkgs.nixlore.dev>
References: <116074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116074#issuecomment-801005439
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * I couldn't use your suggested change because it always prioritizes the settings in the `config` section for the merge

I believe the intention of RFC42 is to use `mkDefault` and `mkForce` to handle this. If you want a setting to be easily overridden by the sysadmin without second consideration then use `mkDefault`. If you want to imply a value shouldn't be changed unless the sysadmin knows what they are doing then they can use `mkForce`.

```
services.discourse.settings = mapAttrs (name: mkDefault) {
# all your settings here
}:
```

This would be the equivalent to what you have, I believe. Either way is completely fine 👍 Thanks @talyz!

I'll send you some config for `postfix` shortly that will probably work.
