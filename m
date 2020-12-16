From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: createHome: Ensure HOME permissions, fix description
Date: Wed, 16 Dec 2020 16:45:37 +0000
Message-ID: <106995.r553880533@nixpkgs.nixlore.dev>
In-Reply-To: <106995@nixpkgs.nixlore.dev>
References: <106995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106995#pullrequestreview-553880533
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

After reviewing and considering this PR a bit more I have decided I'm incorrect and this change is good in my opinion :+1: This change **does** allow declarative, flexible, user creation when combined with `tmpfiles`:
```
users.users.foo = {
  isNormalUser = false;
  createHome = false;
};

systemd.tmpfiles.rules = [
  "d ${config.users.users.foo} 0750 foo users"
];
```

Reviewed-by: aanderse <aanderse@users.noreply.github.com>
