From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: revert change to RuntimeDirectoryMode
Date: Tue, 11 Jul 2023 15:49:09 +0000
Message-ID: <242863.c1631072412@nixpkgs.nixlore.dev>
In-Reply-To: <242863@nixpkgs.nixlore.dev>
References: <242863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242863#issuecomment-1631072412
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we also implement that and default it to at least 660?

I do not understand what the benefit of doing so would be.
It feels to me like diverging from upstream, just for the sake of it.

> Also is the resolution in [#208605 (comment)](https://github.com/NixOS/nixpkgs/pull/208605#discussion_r1114852766) not enough? Should we write that into the changelog?

#208605 should have had a changelog entry. Yes.

I'd argue
```nix
  users.users.nginx = {
    extraGroups = [ "gitea" ];
  };
```

(taken from the linked comment) is much worse, as it allows read-access to `/var/lib/gitea/`.

Also, I'd say a user assumes `server.UNIX_SOCKET_PERMISSION` to just work™ (like any other option; which it doesn't now).
Meaning, we need a change either way IMHO.
