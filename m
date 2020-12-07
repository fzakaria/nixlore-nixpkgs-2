From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: make services with DynamicUser depend on nscd
Date: Mon, 07 Dec 2020 19:38:36 +0000
Message-ID: <105354.c740135684@nixpkgs.nixlore.dev>
In-Reply-To: <105354@nixpkgs.nixlore.dev>
References: <105354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105354#issuecomment-740135684
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not managing UIDs does not work. UID ownership is sticky. Say you deploy `postgres` and then in the next deploy remove `postgres` and then deploy `nginx`. Suddenly your `nginx` instance has read/write access to all of `postgres`'s data as it recycled the UID.
> 
> The alternative is managing a list of global UIDs and make sure you never reuse any of them but that's also not nice (but is how we coped in NixOS before this feature)
> 
> `DynamicUser` is a neat way of both not having to think of uids but still protect again UID reuse attacks. When it's enabled the unit can only write to files in `StateDirectory=` and systemd makes sure to manage this directory in such a way that UID reuse attacks can not occur.
> 
> From the manpage:
> 
> ```
>            If DynamicUser= is used in conjunction with StateDirectory=, the
>            logic for CacheDirectory= and LogsDirectory= is slightly altered:
>            the directories are created below /var/lib/private,
>            /var/cache/private and /var/log/private, respectively, which are
>            host directories made inaccessible to unprivileged users, which
>            ensures that access to these directories cannot be gained through
>            dynamic user ID recycling. Symbolic links are created to hide this
>            difference in behaviour. Both from perspective of the host and from
>            inside the unit, the relevant directories hence always appear
>            directly below /var/lib, /var/cache and /var/log.
> ```

NixOS actually has `/var/lib/nixos/uid-map` and similar for groups to not reuse uids for different users.
