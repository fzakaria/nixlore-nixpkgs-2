From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools.streamLayeredImage: expose conf / streamScript in passthru
Date: Tue, 23 Mar 2021 10:18:26 +0000
Message-ID: <116119.c804785023@nixpkgs.nixlore.dev>
In-Reply-To: <116119@nixpkgs.nixlore.dev>
References: <116119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116119#issuecomment-804785023
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually this sounds a lot like the default `imageTag` behavior. Is that not sufficient?

```
nix-repl> i = dockerTools.streamLayeredImage { name = "test"; config.Cmd = hello; }             

nix-repl> i.imageTag                                                                
"cp3qpvzqfz05rx3kvj04lxpdkpaxzr0p"

nix-repl> i = dockerTools.streamLayeredImage { name = "test"; config.Cmd = [hello "--help"]; }

nix-repl> i.imageTag                                                                           
"wpvyhqr2gs3jq3rxv7yfpqdi37kq12d6"
```

It's currently based only on the `conf` derivation output hash, so indeed it does not capture changes in the streaming script. We could fix that by moving the `conf` build (the custom json) into the `result` (stream script wrapper) derivation. It may also be useful to prefix a human-understandable string.

These changes can be made without increasing the interface surface area too much, they're testable and seem quite useful. Do you need something else?
