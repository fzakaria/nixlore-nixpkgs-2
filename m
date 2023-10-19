From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guix: init at 1.4.0
Date: Thu, 19 Oct 2023 22:49:00 +0000
Message-ID: <246975.c1771807559@nixpkgs.nixlore.dev>
In-Reply-To: <246975@nixpkgs.nixlore.dev>
References: <246975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246975#issuecomment-1771807559
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to be working:

```bash
$ sudo result/bin/guix-daemon --build-users-group=nixbld
accepted connection from pid 730770, user weijia
```

```bash
$ result/bin/guix build hello --check
La dérivation suivante sera compilée :
  /gnu/store/as3n66w4nd9s0lrq8i0w6xlh58hps9p1-hello-2.12.1.drv
construction de /gnu/store/as3n66w4nd9s0lrq8i0w6xlh58hps9p1-hello-2.12.1.drv...
starting phase `set-SOURCE-DATE-EPOCH'
phase `set-SOURCE-DATE-EPOCH' succeeded after 0.0 seconds
starting phase `set-paths'
...
phase `compress-documentation' succeeded after 0.1 seconds
construction de /gnu/store/as3n66w4nd9s0lrq8i0w6xlh58hps9p1-hello-2.12.1.drv réussie
construction de /gnu/store/as3n66w4nd9s0lrq8i0w6xlh58hps9p1-hello-2.12.1.drv réussie
/gnu/store/s2qnbdlrwlx47h5p6rxlylny1259srmj-hello-2.12.1

$ result/bin/guix shell hello
$ hello
Hello, world!
```
