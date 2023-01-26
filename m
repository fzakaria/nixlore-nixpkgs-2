From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddnet: 16.5 -> 16.7.2
Date: Thu, 26 Jan 2023 12:24:28 +0000
Message-ID: <212735.c1404928478@nixpkgs.nixlore.dev>
In-Reply-To: <212735@nixpkgs.nixlore.dev>
References: <212735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212735#issuecomment-1404928478
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/darwin-maintainers (I hope it's okay to ping, AFAICT that's what this team is for)

I need help figuring out what's going on with the x86_64-darwin build of `ddnet`. See https://github.com/ddnet/ddnet/pull/5913 for context.

Why is `pthread_attr_set_qos_class_np` undefined in the ofborg builder? It's supposed to be [available](https://github.com/ddnet/ddnet/pull/5913#issuecomment-1404851577) starting with mac 10.10, and [this log](https://logs.nix.ci/?key=nixos/nixpkgs.212735&attempt_id=c5e1036c-a697-47fb-ac33-2f2821e3ca41) shows that `MAC_OS_X_VERSION_MIN_REQUIRED` is set to 101300. Is that the actual version the builder runs on? How should we check this properly?
