From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] coreutils: Disable SEEK_HOLE due to corruption
Date: Wed, 27 Oct 2021 18:18:06 +0000
Message-ID: <143097.c953191395@nixpkgs.nixlore.dev>
In-Reply-To: <143097@nixpkgs.nixlore.dev>
References: <143097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143097#issuecomment-953191395
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wondering why my build server was  having is issues:

```
sudo zpool status -v nixstore
  pool: nixstore
...
errors: Permanent errors have been detected in the following files:

        /nix/store/.links
        
$ ls /nix/store/.links
"/nix/store/.links": Invalid exchange (os error 52)
```

I've disabled auto-optimise for now. But if I want to re-enable it I would have to destroy that pool
