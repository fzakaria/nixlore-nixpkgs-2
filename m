From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsjail: fix bison link error
Date: Mon, 26 Apr 2021 11:32:07 +0000
Message-ID: <120462.c826761992@nixpkgs.nixlore.dev>
In-Reply-To: <120462@nixpkgs.nixlore.dev>
References: <120462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120462#issuecomment-826761992
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey Davidak,

Thanks for taking the time to review this, it's much appreciated <3

Basically, nsjail is complaining about /bin/echo not being present in
your chroot. I assume your host system is running NixOS right? If that's
the case, this error is to be expected: you're chrooting on your host /
filesystem and NixOS is not exposing echo on /bin/echo.

Try something like that in your nixpkgs checkout instead:

    » echoBin=$(nix-build -A pkgs.coreutils)"/bin/echo"
    » nix-build -A pkgs.nsjail
    » $(nix-build -A pkgs.nsjail)/bin/nsjail  -Mo --chroot / -- $echoBin "ABC"
    [I][2021-04-26T13:29:19+0200] Mode: STANDALONE_ONCE
    [I][2021-04-26T13:29:19+0200] Jail parameters: hostname:'NSJAIL', chroot:'/', process:'/nix/store/lr96h3dlny8aiba9p3rmxcxfda0ijj08-coreutils-8.32/bin/echo', bind:[::]:0, max_conns_per_ip:0, time_limit:0, personality:0, daemonize:false, clone_newnet:true, clone_newuser:true, clone_newns:true, clone_newpid:true, clone_newipc:true, clone_newuts:true, clone_newcgroup:true, keep_caps:false, disable_no_new_privs:false, max_cpus:0
    [I][2021-04-26T13:29:19+0200] Mount: '/' -> '/' flags:MS_RDONLY|MS_BIND|MS_REC|MS_PRIVATE type:'' options:'' dir:true
    [I][2021-04-26T13:29:19+0200] Mount: '/proc' flags:MS_RDONLY type:'proc' options:'' dir:true
    [I][2021-04-26T13:29:19+0200] Uid map: inside_uid:1000 outside_uid:1000 count:1 newuidmap:false
    [I][2021-04-26T13:29:19+0200] Gid map: inside_gid:100 outside_gid:100 count:1 newgidmap:false
    [I][2021-04-26T13:29:19+0200] Executing '/nix/store/lr96h3dlny8aiba9p3rmxcxfda0ijj08-coreutils-8.32/bin/echo' for '[STANDALONE MODE]'
    ABC
    [I][2021-04-26T13:29:19+0200] pid=23068 ([STANDALONE MODE]) exited with status: 0, (PIDs left: 0)
