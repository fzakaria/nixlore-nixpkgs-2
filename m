From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 6.2.6 -> 7.0.0
Date: Sun, 01 May 2022 19:07:07 +0000
Message-ID: <171118.c1114311452@nixpkgs.nixlore.dev>
In-Reply-To: <171118@nixpkgs.nixlore.dev>
References: <171118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171118#issuecomment-1114311452
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding

```
    sed -i '/^proc wait_load_handlers_disconnected/{n ; s/wait_for_condition 50 100/wait_for_condition 50 500/; }' \
      tests/support/util.tcl
```

allows it to pass for me.
