From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] timescaledb_toolkit: init at 1.14.0
Date: Sun, 30 Oct 2022 19:32:32 +0000
Message-ID: <186276.c1296334012@nixpkgs.nixlore.dev>
In-Reply-To: <186276@nixpkgs.nixlore.dev>
References: <186276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186276#issuecomment-1296334012
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here are some evil hacks with which cargo-pgx/postgresql run at build time, but it now fails at a different place:

Code: https://github.com/typetetris/nixpkgs/commit/fa14c5e93921d4e8d39e8cc1d82f6efc9f817c22

Failure:
```
   Compiling pgx-utils v0.4.5                                                                                                                                 
   Compiling nalgebra v0.27.1                                                                                                                                 
   Compiling pgx-pg-sys v0.4.5                                                                                                                                
   Compiling pgx-macros v0.4.5                                                                                                                                
error: failed to run custom build command for `pgx-pg-sys v0.4.5`                                                                                             
                                                                                                                                                              
Caused by:                                                                                                                                                    
  process didn't exit successfully: `/build/source/target/release/build/pgx-pg-sys-525c36ceb182b0cd/build-script-build` (exit status: 101)                    
  --- stdout                                                                                                                                                  
  cargo:rerun-if-env-changed=PGX_PG_SYS_GENERATE_BINDINGS_FOR_RELEASE                                                                                         
  cargo:rerun-if-changed=/build/tmp.HYSAByhqtc/config.toml                                                                                                    
  cargo:rerun-if-changed=include/pg10.h                                                                                                                       
  cargo:rerun-if-changed=include/pg11.h                                        
  cargo:rerun-if-changed=include/pg12.h                                                                                                                       
  cargo:rerun-if-changed=include/pg13.h                                                                                                                       
  cargo:rerun-if-changed=include/pg14.h                                                                                                                       
  cargo:rerun-if-changed=cshim/pgx-cshim.c                                                                                                                    
  cargo:rerun-if-changed=cshim/Makefile                                                                                                                       
                                                                                                                                                              
  --- stderr                                                                                                                                                  
  manifest_dir=/build/timescaledb_toolkit-1.11.0-vendor.tar.gz/pgx-pg-sys                                                                                     
  shim_src=/build/timescaledb_toolkit-1.11.0-vendor.tar.gz/pgx-pg-sys/cshim                                                                                   
  shim_dst=/build/source/target/release/build/pgx-pg-sys-2320b93506f5120f/out/cshim                                                                           
  Generating bindings for pg14                                                                                                                                
  /nix/store/p6knl0hcfah9myg5xzn5kxd1kjp3fiy5-glibc-armv7l-unknown-linux-gnueabihf-2.35-163-dev/include/gnu/stubs.h:7:11: fatal error: 'gnu/stubs-soft.h' file not found                                                                                                                                                    
  /nix/store/p6knl0hcfah9myg5xzn5kxd1kjp3fiy5-glibc-armv7l-unknown-linux-gnueabihf-2.35-163-dev/include/gnu/stubs.h:7:11: fatal error: 'gnu/stubs-soft.h' file not found, err: true                                                                                                                                         
  thread 'main' panicked at 'Unable to generate bindings for pg14: ()', /build/timescaledb_toolkit-1.11.0-vendor.tar.gz/pgx-pg-sys/build.rs:530:13            
  stack backtrace:                                                                                                                                            
     0:     0x555555e3898c - <std::sys_common::backtrace::_print::DisplayBacktrace as core::fmt::Display>::fmt::hf2ea00d5f3b53d9f                             
     1:     0x555555e6a3de - core::fmt::write::ha076a7e65c6b1874                                                                                              
     2:     0x555555e4a671 - std::io::Write::write_fmt::h9630bb3b0fe886f5                                                                                                                                                                                                                                                   
     3:     0x555555e52a45 - std::panicking::default_hook::{{closure}}::h64163197f96398c1                                                                     
     4:     0x555555e526a2 - std::panicking::default_hook::h92625161492e6b48       
```
Again I am at a loss.
