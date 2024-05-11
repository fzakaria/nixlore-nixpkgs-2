From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] stdenv: single make jobserver across multiple nix builds
Date: Sat, 11 May 2024 01:00:03 +0000
Message-ID: <143820.rc1597320404@nixpkgs.nixlore.dev>
In-Reply-To: <143820.r2050973030@nixpkgs.nixlore.dev>
References: <143820@nixpkgs.nixlore.dev> <143820.r2050973030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143820#discussion_r1597320404
X-GitHub-Login: lf-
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

contemplating how this works under contention:

1. clients doing blocking read() will always go first
2. this looks very liable to cause spurious wakeups on poll waiters since it wakes every poller so they will thundering-herd into read().

I am assuming both of these are by design, but I do wonder if poll/async io based users would get more or less totally deprioritized by accident over blocking ones: I am assuming that if you have a loop that looks like:

```
for (;;) {
    set = poll()
    if (set[fd] is readable) {
        toks = read(fd); 
        if (toks != -1) {
             // do whatever
             break;
        } else {
             if (errno == EAGAIN) {
                 continue;
             }
        }
    }
}
```

then if you have another process that wins the race from `poll()` to `read()`, some nonblocking client would not get tokens in a pretty unfairly distributed manner.

Is this a correct assessment?

To be fair, I don't think this could be written in a way that doesn't have this problem if it is FUSE. The only way I could conceive it working is if we used unix sockets that have *actual requests* for slots and somewhat of client identity (and then can also do requesting linker slots), then we could *deterministically* wake up single clients and give them the slot they asked for.
