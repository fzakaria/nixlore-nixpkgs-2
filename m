From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: cross compile support
Date: Thu, 05 Sep 2024 18:02:20 +0000
Message-ID: <222407.c2332339689@nixpkgs.nixlore.dev>
In-Reply-To: <222407@nixpkgs.nixlore.dev>
References: <222407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222407#issuecomment-2332339689
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build from x86_64-linux to aarch64-linux
```
> nix-build -A pkgsCross.aarch64-multiplatform.beam_minimal.packages.erlang_27
<SNIP>
 GEN    man_index.md
{error,"ERL_TOP environment variable doesn't match the PATH /nix/store/aclb8fi43i91v1ch3vp9ql87zgscqdjy-erlang-27.0/lib/erlang/lib/sasl-4.2.2/ebin/alarm_handler.beam",
       [{otp_man_index,module_path_to_app_vsn,1,
                       [{file,"src/otp_man_index.erl"},{line,80}]},
        {otp_man_index,'-module_table/0-fun-0-',1,
                       [{file,"src/otp_man_index.erl"},{line,55}]},
        {lists,filtermap_1,2,[{file,"lists.erl"},{line,2279}]},
        {otp_man_index,module_table,0,
                       [{file,"src/otp_man_index.erl"},{line,50}]},
        {otp_man_index,gen,1,[{file,"src/otp_man_index.erl"},{line,37}]},
        {init,start_it,1,[]},
        {init,start_em,1,[]},
        {init,do_boot,3,[]}]}{exit,1,[{otp_man_index,gen,1,[{file,"src/otp_man_index.erl"},{line,41}]},{init,start_it,1,[]},{init,start_em,1,[]},{init,do_boot,3,[]}]}
Runtime terminating during boot (1)

Crash dump is being written to: erl_crash.dump...done
make[3]: *** [Makefile:78: man_index.md] Error 1
```
