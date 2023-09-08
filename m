From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jupyterhub: add automatic migrations
Date: Fri, 08 Sep 2023 12:55:54 +0000
Message-ID: <254013.c1711629228@nixpkgs.nixlore.dev>
In-Reply-To: <254013@nixpkgs.nixlore.dev>
References: <254013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254013#issuecomment-1711629228
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I might need to add something like this:

```
systemd.services.jupyterhub.environment = {
  PYTHONPATH = "${cfg.jupyterhubEnv}/${cfg.jupyterhubEnv.python.sitePackages}";
};
```

It feels wrong though, but I don't know how to fix the Python path issue otherwise..
