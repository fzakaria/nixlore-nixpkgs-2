From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ntopng: bump, use a separate user and redis instance
Date: Mon, 14 Feb 2022 13:25:12 +0000
Message-ID: <159538.c1039084817@nixpkgs.nixlore.dev>
In-Reply-To: <159538@nixpkgs.nixlore.dev>
References: <159538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159538#issuecomment-1039084817
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed Redis server name and went down the rabbit hole of using Redis Unix socket. I ended up updating the package itself, which got to be troublesome. I've asked upstream support in their community Telegram chat, reposting here for convenience:

> Hi! I'm packaging latest ntopng (5.2.1) for NixOS, and have encountered an error during startup:
> ```
> [Ntop.cpp:345] ERROR: Invalid directory /nix/store/dqjb3mq569g1ybqxxsbn6xzmgcklaw9l-ntopng-5.2.1/share/ntopng specified
> ```
> This long path is where we install ntopng; it's mounted read-only. Looking at the source code, `prefs->get_data_dir()` is assumed to be writable.
> Looking at Prefs.cpp: data_dir is first set to `CONST_DEFAULT_DATA_DIR`, which is equal to `"/var/lib/ntopng"`. So far so good. Then, however, in `Prefs::checkOptions` we do:
> ```
> free(data_dir);
> data_dir = strdup(ntop->get_install_dir());
> ```
> It feels confusing, because these two directories usually have quite different purposes. Investigating further, there is also `--data-dir` option, which sets `ntop->setWorkingDir` instead.
> 
> Is there a list of various directories ntopng uses somewhere? Is installation directory expected to be writable?
