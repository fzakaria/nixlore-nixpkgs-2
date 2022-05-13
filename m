From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mongodb: fixes build and sanitize package
Date: Fri, 13 May 2022 20:42:30 +0000
Message-ID: <172009.c1126479657@nixpkgs.nixlore.dev>
In-Reply-To: <172009@nixpkgs.nixlore.dev>
References: <172009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172009#issuecomment-1126479657
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 172009` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> 2 packages blacklisted:
> * nixos-install-tools
> * tests.nixos-functions.nixos-test
> 
> 1 package failed to build:
> * mongodb (mongodb-5_0)
> 
> 3 packages built:
> * mongodb-4_0
> * mongodb-4_2
> * mongodb-4_4
> 
> Details of the mongodb 5.0 error:
> 
> ```
> error: builder for '/nix/store/5iwjkqk6mm67g3z2vfv4d516gzwhvjq0-mongodb-5.0.8.drv' failed with exit code 2;
>        last 10 log lines:
>        > /nix/store/xbn6671zadppwl968j7x13bprvwiyssb-boost-1.77.0/lib/libboost_log.a(syslog_backend.o):function boost::asio::detail::scheduler::capture_current_exception(): error: undefined reference to 'std::__exception_ptr::exception_ptr::_M_release()'
>        > /nix/store/xbn6671zadppwl968j7x13bprvwiyssb-boost-1.77.0/lib/libboost_log.a(syslog_backend.o):function boost::asio::detail::scheduler::capture_current_exception(): error: undefined reference to 'std::__exception_ptr::exception_ptr::_M_release()'
>        > /nix/store/xbn6671zadppwl968j7x13bprvwiyssb-boost-1.77.0/lib/libboost_log.a(syslog_backend.o):function boost::asio::detail::scheduler::run(boost::system::error_code&): error: undefined reference to 'std::__exception_ptr::exception_ptr::_M_addref()'
>        > Compiling build/nixos/mongo/s/commands/cluster_move_chunk_cmd.o
>        > Compiling build/nixos/mongo/s/commands/cluster_cleanup_reshard_collection_cmd.o
>        > Compiling build/nixos/mongo/s/commands/cluster_drop_indexes_cmd.o
>        > collect2: error: ld returned 1 exit status
>        > scons: *** [build/nixos/mongo/db/mongod] Error 1
>        > scons: building terminated because of errors.
>        > build/nixos/mongo/db/mongod failed: Error 1
>        For full logs, run 'nix log /nix/store/5iwjkqk6mm67g3z2vfv4d516gzwhvjq0-mongodb-5.0.8.drv'.
> ```

Oh crap, did not expected v5.0 to break again, as soon as I get to my desktop I will try to debug it again.

Thanks for building :)
