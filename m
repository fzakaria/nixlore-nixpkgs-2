From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] services.openssh: remove authorizedKeysCommand*
Date: Fri, 06 Oct 2023 22:30:00 +0000
Message-ID: <215397.c1751467209@nixpkgs.nixlore.dev>
In-Reply-To: <215397@nixpkgs.nixlore.dev>
References: <215397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215397#issuecomment-1751467209
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil as the RFC42 champion do you have any advice for our situation?

the ssh file format will sometimes require that `key` of `type = listOf x` be transformed into `key x1 x2 x3 ...`, sometimes into `key x1,x2,x3,...`, and sometimes `key x1\nkey x2\nkey x3`... obviously this is problematic when we try to use a `settings` option for a file format like this

it almost feels as if adding a new overridable attribute called `toString` to `mkOption` would be useful... then we could do something like this:
```
key = mkOption {
  type = with types; listOf str;
  toString = x: concatStringsSep " " x; # vs `x: concatStringsSep "," x;` vs ... something something `listAsDuplicates = true`...? 🤔
};
```

at the same time that feels very overkill for a problem that _rarely_ occurs for us

i'm not expecting you to pull a rabbit out of your hat but i find it is usually worth pinging you on topics like this... so why not :smile:

any ideas? :heart:
