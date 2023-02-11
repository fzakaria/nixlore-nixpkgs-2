From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nushell: fails to build on x86_64-darwin
Date: Sat, 11 Feb 2023 13:27:23 +0000
Message-ID: <214872.c1426769701@nixpkgs.nixlore.dev>
In-Reply-To: <214872@nixpkgs.nixlore.dev>
References: <214872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214872#issuecomment-1426769701
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @amz-x that is great news! I am hopeful that #215059 can resolve it.
> 
> @wegank I see that you marked this as resolved by #215782. However, this does not seem to have resolved the issue for me. I am still receiving the same error when trying to build `nushell`:
> 
> ```
> error: builder for '/nix/store/c0pkdjfxwdvmkiwwh2zsnj2625dxawag-nushell-0.75.0.drv' failed with exit code 101;
>        last 10 log lines:
>        >   = note: Undefined symbols for architecture x86_64:
>        >             "_kCFURLVolumeAvailableCapacityForImportantUsageKey", referenced from:
>        >                 _$LT$sysinfo..apple..disk..Disk$u20$as$u20$sysinfo..traits..DiskExt$GT$::refresh::h3cc64d9b2cf97f93 in nu-72036f9e72d4f945.sysinfo-a32bb0760ff2e40d.sysinfo.26688a53-cgu.11.rcgu.o.rcgu.o
>        >                 sysinfo::apple::disk::get_disks::h86f062a8f7a628cb in nu-72036f9e72d4f945.sysinfo-a32bb0760ff2e40d.sysinfo.26688a53-cgu.11.rcgu.o.rcgu.o
>        >                 sysinfo::apple::disk::get_available_volume_space::h89d71545bfc1fec1 (.llvm.4439549944550214236) in nu-72036f9e72d4f945.sysinfo-a32bb0760ff2e40d.sysinfo.26688a53-cgu.11.rcgu.o.rcgu.o
>        >           ld: symbol(s) not found for architecture x86_64
>        >           clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
>        >
>        >
>        > error: could not compile `nu` due to previous error
>        For full logs, run 'nix log /nix/store/c0pkdjfxwdvmkiwwh2zsnj2625dxawag-nushell-0.75.0.drv'.
> ```

The ofborg test did pass, see https://github.com/NixOS/nixpkgs/runs/11270409222. Maybe you have to build it on master?

Also, I don't think #215059 will help, as the author of that PR.
