From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] granted: 0.14.4 -> 0.16.0
Date: Mon, 18 Sep 2023 14:14:17 +0000
Message-ID: <255764.c1723514189@nixpkgs.nixlore.dev>
In-Reply-To: <255764@nixpkgs.nixlore.dev>
References: <255764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255764#issuecomment-1723514189
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use it now currently, but if you tested all of the workflows, please go ahead and remove `broken` attribute.

--

I've briefly checked what did not work for me is getting the alias to work, still the same:

```
❯ bash                                                                                                                                                                                                                                         
bash-5.2$ export SHELL=/bin/bash                                                                                                                                                                                                               
bash-5.2$ assume                                                                                                                                                                                                                               
[i] To assume roles with Granted, we need to add an alias to your shell profile (https://docs.commonfate.io/granted/internals/shell-alias)                                                                                                     
? Install bash alias at /Users/ivan/.bash_profile (Y/n)                                                                                                                                                                                        
[✘] interrupt                                                                                                                                                                                                                                  
bash-5.2$ cat ~/.bash_profile                                                                                                                                                                                                                  
                                                                                                                                                                                                                                               
alias assume=". assume"                                                                                                                                                                                                                        
bash-5.2$ assume                                                                                                                                                                                                                               
[i] To assume roles with Granted, we need to add an alias to your shell profile (https://docs.commonfate.io/granted/internals/shell-alias)                                                                                                     
? Install bash alias at /Users/ivan/.bash_profile Yes                                                                                                                                                                                          
                                                                                                                                                                                                                                               
[✘] the Granted alias has already been added to /Users/ivan/.bash_profile                                                                                                                                                                      
bash-5.2$                                                                                                                                                                                                                                      
exit                                                                                                                                                                                                                                           
❯ bash                                                                                                                                                                                                                                         
bash-5.2$ export SHELL=/bin/bash                                                                                                                                                                                                               
bash-5.2$ assume                                                                                                                                                                                                                               
[i] To assume roles with Granted, we need to add an alias to your shell profile (https://docs.commonfate.io/granted/internals/shell-alias)                                                                                                     
? Install bash alias at /Users/ivan/.bash_profile Yes                                                                                                                                                                                          
                                                                                                                                                                                                                                               
[✘] the Granted alias has already been added to /Users/ivan/.bash_profile                                                                                                                                                                      
bash-5.2$
```

-- 

Later found this issue: https://github.com/common-fate/granted/issues/415 and this probably could remove the broken attribute. And it looks like the assume binary now works.

But let's probably do it in another PR.
