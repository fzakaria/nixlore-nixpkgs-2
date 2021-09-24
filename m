From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discourse NixOS test keeps restarting discourse
Date: Fri, 24 Sep 2021 13:21:38 +0000
Message-ID: <138844.c926620288@nixpkgs.nixlore.dev>
In-Reply-To: <138844@nixpkgs.nixlore.dev>
References: <138844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138844#issuecomment-926620288
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It doesn't seem to be CPU-bound at all. My idea is that it's slowed down by I/O through the 9pfs.
```
top - 13:20:19 up 35 min,  1 user,  load average: 1.17, 1.41, 1.64
Tasks:  99 total,   1 running,  98 sleeping,   0 stopped,   0 zombie
%Cpu0  :   1.6/1.6     3[||                                                                     ]
%Cpu1  :   0.0/0.3     0[                                                                       ]
%Cpu2  :   0.0/0.4     0[                                                                       ]
%Cpu3  :   0.0/0.3     0[                                                                       ]
GiB Mem : 14.5/3.8      [||||||||||                                                             ]
GiB Swap:  0.0/0.0      [                                                                       ]

    PID USER      PR  NI    VIRT    RES    SHR S  %CPU  %MEM     TIME+ COMMAND                   
      1 root      20   0  162.7m   9.1m   6.8m S   0.0   0.2   0:01.07 systemd                   
    525 root      20   0   37.3m   6.8m   6.1m S   0.0   0.2   0:00.26  `- systemd-journal       
    542 root      20   0   21.9m   6.6m   5.2m S   0.0   0.2   0:00.34  `- systemd-udevd         
    804 root      20   0    9.6m   5.6m   5.0m S   0.0   0.1   0:00.04  `- systemd-logind        
    834 message+  20   0    7.4m   3.7m   3.2m S   0.0   0.1   0:00.05  `- dbus-daemon           
    889 root      20   0  217.3m   0.2m   0.2m S   0.0   0.0   0:00.01  `- agetty                
    890 root      20   0  219.4m   3.2m   2.8m S   0.0   0.1   0:00.02  `- login                 
   1085 rnhmjoj   20   0  221.3m   6.0m   3.5m S   0.0   0.2   0:00.87      `- bash              
   2484 root      20   0  218.9m   3.4m   3.1m S   0.0   0.1   0:00.00          `- sudo          
   2485 root      20   0  223.7m   4.9m   4.4m S   0.0   0.1   0:00.00              `- systemctl 
   2486 root      20   0    8.7m   2.0m   1.6m S   0.0   0.1   0:00.00                  `- syste+
   2535 rnhmjoj   20   0  221.5m   3.5m   3.1m R   1.6   0.1   0:08.45          `- top           
    891 redis     20   0  271.6m   9.4m   7.1m S   0.3   0.2   0:16.98  `- redis-server          
    900 nginx     20   0   43.2m   9.3m   7.7m S   0.0   0.2   0:00.04  `- nginx                 
    903 nginx     20   0   43.4m   2.5m   0.9m S   0.0   0.1   0:00.00      `- nginx             
    904 nginx     20   0   43.4m   2.6m   0.9m S   0.0   0.1   0:00.00      `- nginx             
    974 root      20   0    3.2m   1.9m   1.5m S   0.0   0.0   0:00.00  `- dhcpcd                
   1031 nscd      20   0  910.8m   2.6m   2.3m S   0.0   0.1   0:00.12  `- nscd                  
   1047 postgres  20   0  285.5m  17.0m  15.9m S   0.0   0.4   0:00.08  `- postgres              
   1049 postgres  20   0  285.7m  13.9m  12.5m S   0.0   0.4   0:00.26      `- postgres          
   1050 postgres  20   0  285.6m  12.5m  11.2m S   0.0   0.3   0:00.30      `- postgres          
   1051 postgres  20   0  285.5m   4.5m   3.3m S   0.0   0.1   0:00.29      `- postgres          
   1052 postgres  20   0  286.0m   6.3m   4.8m S   0.0   0.2   0:00.03      `- postgres          
   1053 postgres  20   0  270.8m   3.9m   2.5m S   0.0   0.1   0:00.31      `- postgres          
   1054 postgres  20   0  286.0m   6.1m   4.7m S   0.0   0.2   0:00.00      `- postgres          
   1078 rnhmjoj   20   0   11.4m   7.2m   6.3m S   0.0   0.2   0:00.05  `- systemd               
   1079 rnhmjoj   20   0  164.3m   2.3m   0.0m S   0.0   0.1   0:00.00      `- (sd-pam)          
   2289 polkitu+  20   0 2876.0m  23.3m  18.8m S   0.0   0.6   0:00.13  `- polkitd               
   2495 discour+  20   0  218.2m   3.2m   2.7m S   0.0   0.1   0:00.00  `- discourse-pre-s       
   2533 discour+  20   0  322.4m  47.7m   8.9m D   3.3   1.2   0:02.65      `- rake              
      2 root      20   0    0.0m   0.0m   0.0m S   0.0   0.0   0:00.00 kthreadd                  
```
