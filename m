From: "smunix" <smunix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python unstable 2022-01-13
Date: Fri, 11 Feb 2022 11:00:19 +0000
Message-ID: <154969.c1036087292@nixpkgs.nixlore.dev>
In-Reply-To: <154969@nixpkgs.nixlore.dev>
References: <154969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154969#issuecomment-1036087292
X-GitHub-Login: smunix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update has broken `kitty`  #155717
```sh
❯ sudo nixos-rebuild switch                                                                                                                                                                                                                                                  [99/370]
building the system configuration...                                                                                                                                                                                                                                                 
warning: Git tree '/etc/nixos' is dirty                        
error: builder for '/nix/store/dhah3nazhf161y7rb77770khvmsxs8xh-kitty-0.24.2.drv' failed with exit code 2;                                                                                                                                                                           
       last 10 log lines:                                    
       >     for result in self.emit(name, *args, allowed_exceptions=allowed_exceptions):                                                 
       >   File "/nix/store/13z9v2893iapkj12gk47q04w2197gysq-python3.9-sphinx-4.4.0/lib/python3.9/site-packages/sphinx/events.py", line 109, in emit
       >     raise ExtensionError(__("Handler %r for event %r threw an exception") %                                                      
       > sphinx.errors.ExtensionError: Handler <function _html_page_context at 0x7ffff3218c10> for event 'html-page-context' threw an exception (exception: [Errno 2] No such file or directory: '/nix/store/pppq4jc77qw9qv4rqghqa32rjdm314hq-python3.9-furo-2022.1.2/lib/python3.9/s
ite-packages/furo/theme/furo/static/styles/furo.css')                                                                                     
       >                                         
       > Extension error (furo):                    
       > Handler <function _html_page_context at 0x7ffff3218c10> for event 'html-page-context' threw an exception (exception: [Errno 2] No such file or directory: '/nix/store/pppq4jc77qw9qv4rqghqa32rjdm314hq-python3.9-furo-2022.1.2/lib/python3.9/site-packages/furo/theme/furo/s
tatic/styles/furo.css')                    
       > make[1]: *** [Makefile:24: html] Error 2                                                                                                                                                                                                                                    
       > make[1]: Leaving directory '/build/source/docs'                                                                                                                                                                                                                             
```
