From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Mon, 12 Apr 2021 13:49:24 +0000
Message-ID: <119110.c817828060@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-817828060
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @mohe2015 With `install -d -m 0700 /var/lib/peertube/config` Such an error is possible;
> 
> ```
> апр 12 16:32:05 tech 3psh6fqih1n7k4q0fas997k995z3hm67-peertube-pre-start.sh[19089]: /nix/store/3psh6fqih1n7k4q0fas997k995z3hm67-peertube-pre-start.sh: строка 4: /var/lib/peertube/config/local.yaml: Permission denied
> апр 12 16:32:05 tech 3psh6fqih1n7k4q0fas997k995z3hm67-peertube-pre-start.sh[19090]: ln: failed to access '/var/lib/peertube/config/default.yaml': Permission denied
> апр 12 16:32:05 tech 3psh6fqih1n7k4q0fas997k995z3hm67-peertube-pre-start.sh[19091]: ln: failed to access '/var/lib/peertube/config/production.yaml': Permission denied
> ```
> 
> For example, if someone changed the permissions on a directory or file.

What about running ExecStartPre as root (with the `+`) and using
```bash
install --directory --mode=0700 --owner=${cfg.user} --group=${cfg.group} /var/lib/peertube/config
```

> Are these options to be disabled by default?:
> 
> ```
>     redis.createLocally = false;
>     database.createLocally = false;
>     smtp.createLocally = false;
> ```

I think this *may* be useful so it doesn't create databases / starts services unexpectedly but I don't know.
