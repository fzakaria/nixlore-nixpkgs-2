From: "paroxp" <paroxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/prowlarr: add package and datadir options
Date: Sun, 12 Feb 2023 23:15:50 +0000
Message-ID: <215817.c1427160097@nixpkgs.nixlore.dev>
In-Reply-To: <215817@nixpkgs.nixlore.dev>
References: <215817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215817#issuecomment-1427160097
X-GitHub-Login: paroxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had a read through your comment. And whilst I agree with you on the user:group issue, I am not sure how this affects the directory. That is however, my lack of understanding or context.

I've had a go at solving this, first with:

```
    fileSystems."/var/lib/prowlarr" = {
      device = cfg.dataDir;
      options = [ "bind" "rw" ];
      fsType = "none";
    };
```

but that sounded nonsensical to me.  Then deciding you actually mean a property of `systemd` configuration file.

With that in mind, do have a look at my latest commit, see if this is what you meant or need. Do advise otherwise - systemd newbie here.
