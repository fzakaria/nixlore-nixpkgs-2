From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apparmor: 3.1.3 -> 3.1.4
Date: Wed, 24 May 2023 16:47:52 +0000
Message-ID: <233850.c1561578776@nixpkgs.nixlore.dev>
In-Reply-To: <233850@nixpkgs.nixlore.dev>
References: <233850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233850#issuecomment-1561578776
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test fails with:
```
vm-test-run-apparmor> subtest: apparmorRulesFromClosure                                                                                                                               
vm-test-run-apparmor> machine: must succeed: /nix/store/6bcqajyagcc4s3azx0zqnb3rqxd7gdnv-diffutils-3.9/bin/diff /nix/store/7cl42k07w42r0iid8qkm6kmyrlwfqj3z-expected.rules /nix/store/26ixa6f36289ib35pw03mvxgydazb4mm-actual.rules
vm-test-run-apparmor> machine: output: 36a37,42                                                                                                                                       
vm-test-run-apparmor> > mr /nix/store/0fvh2p4irz0lw0cpy2ll1rf2hbhbym3g-xgcc-12.2.0-libgcc/lib/**.so*,                                                                                 
vm-test-run-apparmor> > r /nix/store/0fvh2p4irz0lw0cpy2ll1rf2hbhbym3g-xgcc-12.2.0-libgcc,                                                                                             
vm-test-run-apparmor> > r /nix/store/0fvh2p4irz0lw0cpy2ll1rf2hbhbym3g-xgcc-12.2.0-libgcc/etc/**,                                                                                                                                                                                                                                                                             
vm-test-run-apparmor> > r /nix/store/0fvh2p4irz0lw0cpy2ll1rf2hbhbym3g-xgcc-12.2.0-libgcc/lib/**,                                                                                      
vm-test-run-apparmor> > r /nix/store/0fvh2p4irz0lw0cpy2ll1rf2hbhbym3g-xgcc-12.2.0-libgcc/share/**,                                                                                    
vm-test-run-apparmor> > x /nix/store/0fvh2p4irz0lw0cpy2ll1rf2hbhbym3g-xgcc-12.2.0-libgcc/foo/**,                                                                                                                                                                                                                                                                             
vm-test-run-apparmor>                                                                                                                                                                 
```
I don't use that part, though… who came up with all of this again? @ju1m?

Edit: nevermind, fixed it.
