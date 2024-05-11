From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Sat, 11 May 2024 13:17:38 +0000
Message-ID: <143820.rc1597447738@nixpkgs.nixlore.dev>
In-Reply-To: <143820.rc1597320404@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev> <143820.rc1597320404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#discussion_r1597447738
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-jobserver/nixos-jobserver.cpp b/pkgs/by-name/ni/nixos-jobserver/nixos-jobserver.cpp
> @@ -0,0 +1,463 @@
> [...]
> +static std::optional<std::vector<char>> acl;
> +
> +static unsigned tokens = 0;
> +static std::unordered_set<Context*> poll_waiters;
> +static std::unordered_map<fuse_req_t, Context*> read_waiters;
> +
> +static void wake_waiters()
> +{

that is correct, but it's in inherent problem in poll+read async io. we could keep reading waiters and polling waiters in the same queue and wake them in order until the token supply is exhausted on the assumption that every polling waiter will also read a token very shortly, but to make sure we don't underutilize the machine we'd also need a timeout to wake all the other polling waiters if the previously woken ones haven't picked up their tokens. definitely an area of possible improvement :upside_down_face:
