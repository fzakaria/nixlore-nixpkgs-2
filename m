From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/gitea: add cache option
Date: Sat, 09 Jan 2021 13:17:37 +0000
Message-ID: <108848.c757178631@nixpkgs.nixlore.dev>
In-Reply-To: <108848@nixpkgs.nixlore.dev>
References: <108848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108848#issuecomment-757178631
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I would either call this option `createRedisCacheLocally` or create a few options so the hard-coded values you set can be configured:
```
services.gitea.redis.createLocally = true;
# something to configure db=0,pool_size=100,idle_timeout=180 like...
services.gitea.redis.database = 0;
services.gitea.redis.poolSize = 100;
```

I think my preference is to keep it simple with `createRedisCacheLocally` and let the user configure it themselves without this option if they need more customization (noting such in the `description`).

Why do I care about the name? `useRedisCache` sounds like it should be flexible enough to use a remote host. I like using the word `Locally` to indicate this is not the case.

Aside from that everything looks great. And keep in mind the naming is just my opinion. Maybe you disagree, in which case you can feel free to ignore me 😄 

Aside from that everything looks fine from a quick glance.

ping @Ma27 for review - aren't you the maintainer of this module too? 🤔  If you're not you really should be 😄
