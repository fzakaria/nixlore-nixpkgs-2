From: "smunix" <smunix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.furo: 2021.10.9 -> 2022.1.2
Date: Fri, 11 Feb 2022 10:52:14 +0000
Message-ID: <155717.c1036080083@nixpkgs.nixlore.dev>
In-Reply-To: <155717@nixpkgs.nixlore.dev>
References: <155717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155717#issuecomment-1036080083
X-GitHub-Login: smunix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This update breaks furo. Please don't merge. The directory $out/lib/python3.10/site-packages/furo/theme/furo/static must not be empty but after this update it is. This happens because in order to build these files, furo now depends on webpack-cli but webpack-cli is broken and I couldn't make it work. See [#42275 (comment)](https://github.com/NixOS/nixpkgs/issues/42275#issuecomment-981168616). To see what breaks in practice when updating furo, try building kitty (not on macOS). kitty's documentation will fail to build.

It looks like kitty's documentation is now broken. Has a different PR updating furo been merged? I have this error:
```sh
       >   File "/nix/store/13z9v2893iapkj12gk47q04w2197gysq-python3.9-sphinx-4.4.0/lib/python3.9/site-packages/sphinx/events.py", line 109, in emit
       >     raise ExtensionError(__("Handler %r for event %r threw an exception") %                                                      
       > sphinx.errors.ExtensionError: Handler <function _html_page_context at 0x7ffff3218c10> for event 'html-page-context' threw an exception (exception: [Errno 2] No such file or directory: '/nix/store/pppq4jc77qw9qv4rqghqa32rjdm314hq-python3.9-furo-2022.1.2/lib/python3.9/s
ite-packages/furo/theme/furo/static/styles/furo.css')                                                                                     
       >                                         
       > Extension error (furo):                    
       > Handler <function _html_page_context at 0x7ffff3218c10> for event 'html-page-context' threw an exception (exception: [Errno 2] No such file or directory: '/nix/store/pppq4jc77qw9qv4rqghqa32rjdm314hq-python3.9-furo-2022.1.2/lib/python3.9/site-packages/furo/theme/furo/s
tatic/styles/furo.css')                    
       > make[1]: *** [Makefile:24: html] Error 2                                                                                                                                                                                                                                    

```
