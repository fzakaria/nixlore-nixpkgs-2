From: "brodul" <brodul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] twingate: init at 1.0.60
Date: Mon, 17 Oct 2022 11:02:08 +0000
Message-ID: <144455.c1280680983@nixpkgs.nixlore.dev>
In-Reply-To: <144455@nixpkgs.nixlore.dev>
References: <144455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144455#issuecomment-1280680983
X-GitHub-Login: brodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My organization also uses `twingate` and I tried the PR.

I got an error
![image](https://user-images.githubusercontent.com/204514/196160989-e84d491b-0c8b-4cd5-a93c-d006e7c2e2fa.png)

Then I run `strace`
```
[...]
write(1, "\33[94mEnter the name of your Twin"..., 87Enter the name of your Twingate network (eg. "acme" for "acme.twingate.com"): ) = 87                                                    
read(0, myorg                                                                                                                                                                                
"myorg\n", 8192)                 = 5                                                                                                                                                         
write(1, "checking...\n", 12checking...                                                                                                                                                     
)           = 12                                                                                                                                                                            
brk(0x557c543d2000)                     = 0x557c543d2000                                                                                                                                    
brk(0x557c543be000)                     = 0x557c543be000                                                                                                                                    
openat(AT_FDCWD, "/etc/twingate/controller_url.conf", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)                                                                           
write(6, "<12>Oct 17 09:34:44 twingate-cli"..., 101) = 101                                                                                                                                  
mmap(NULL, 2101248, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_STACK, -1, 0) = 0x7feaeb598000                                                                                                 
mprotect(0x7feaeb599000, 2097152, PROT_READ|PROT_WRITE) = 0                                                                                                                                 
rt_sigprocmask(SIG_BLOCK, ~[], [], 8)   = 0                                                                                                                                                 
clone3({flags=CLONE_VM|CLONE_FS|CLONE_FILES|CLONE_SIGHAND|CLONE_THREAD|CLONE_SYSVSEM|CLONE_SETTLS|CLONE_PARENT_SETTID|CLONE_CHILD_CLEARTID, child_tid=0x7feaeb798910, parent_tid=0x7feaeb798
910, exit_signal=0, stack=0x7feaeb598000, stack_size=0x1ffd80, tls=0x7feaeb798640} => {parent_tid=[81593]}, 88) = 81593                                                                     
rt_sigprocmask(SIG_SETMASK, [], NULL, 8) = 0                                                                                                                                                
futex(0x557c54380330, FUTEX_WAIT_PRIVATE, 2, NULL) = 0                                                                                                                                      
write(6, "<15>Oct 17 09:34:44 twingate-cli"..., 75) = 75                                                                                                                                    
futex(0x557c54380330, FUTEX_WAKE_PRIVATE, 1) = 0                                                                                                                                            
write(8, "\1\0\0\0\0\0\0\0", 8)         = 8                                                                                                                                                 
write(6, "<15>Oct 17 09:34:44 twingate-cli"..., 57) = 57                                                                                                                                    
futex(0x557c54380330, FUTEX_WAKE_PRIVATE, 1) = 1                                                                                                                                            
write(6, "<15>Oct 17 09:34:44 twingate-cli"..., 81) = 81                                                                                                                                    
futex(0x557c54361b58, FUTEX_WAIT_PRIVATE, 4294967295, {tv_sec=29, tv_nsec=999996224}) = 0                                                                                                   
write(8, "\1\0\0\0\0\0\0\0", 8)         = 8                                                                                                                                                 
futex(0x7fead4000d30, FUTEX_WAKE_PRIVATE, 1) = 1                                                                                                                                            
write(6, "<15>Oct 17 09:34:44 twingate-cli"..., 77) = 77                                                                                                                                    
write(8, "\1\0\0\0\0\0\0\0", 8)         = 8                                                                                                                                                 
futex(0x557c54380330, FUTEX_WAIT_PRIVATE, 2, NULL) = -1 EAGAIN (Resource temporarily unavailable)                                                                                           
futex(0x557c54380330, FUTEX_WAIT_PRIVATE, 2, NULL) = -1 EAGAIN (Resource temporarily unavailable)                                                                                           
futex(0x557c54380330, FUTEX_WAIT_PRIVATE, 2, NULL) = -1 EAGAIN (Resource temporarily unavailable)                                                                                           
write(6, "<15>Oct 17 09:34:44 twingate-cli"..., 88) = 88                                                                                                                                    
futex(0x557c54380330, FUTEX_WAKE_PRIVATE, 1) = 1                                                                                                                                            
futex(0x7feaeb798910, FUTEX_WAIT_BITSET|FUTEX_CLOCK_REALTIME, 81593, NULL, FUTEX_BITSET_MATCH_ANY) = 0                                                                                      
write(6, "<15>Oct 17 09:34:44 twingate-cli"..., 76) = 76                                                                                                                                    
write(1, "\33[92mmyorg is a valid Twingate ne"..., 42myorg is a valid Twingate network                                                                                                        
) = 42                                                                                                                                                                                      
openat(AT_FDCWD, "/etc/twingate/network.conf", O_WRONLY|O_CREAT|O_TRUNC|O_CLOEXEC, 0666) = -1 ENOENT (No such file or directory)                                                            
write(2, "No such file or directory", 25No such file or directory) = 25                                                                                                                     
write(2, " (os error ", 11 (os error )             = 11                                                                                                                                     
write(2, "2", 12)                        = 1                                                                                                                                                
write(2, ")", 1))                        = 1                                                                                                                                                
write(2, "\n", 1                                                                                                                                                                            
)                       = 1                                                                                                                                                                 
write(1, "\33[91mExpected myorg but found ''."..., 55Expected myorg but found ''. Try again? [Y/n]: ) = 55
[...]
```
Figured out that the `twingate setup` fails if `/etc/twingate` folder is missing. Once added I got a connection.
