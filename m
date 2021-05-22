From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: protect created files
Date: Sat, 22 May 2021 17:47:10 +0000
Message-ID: <123941.c846441844@nixpkgs.nixlore.dev>
In-Reply-To: <123941@nixpkgs.nixlore.dev>
References: <123941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123941#issuecomment-846441844
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt `root`:

```
[root@matrix:/var/lib/matrix-synapse]# ls -lah homeserver.signing.key
-rw-r--r-- 1 root root 59 Mar  3  2019 homeserver.signing.key
```

I guess this is because the `matrix-synapse` module had `PermissionsStartOnly = true` until Dec 2019 and the key is generated in `ExecStartPre`.
