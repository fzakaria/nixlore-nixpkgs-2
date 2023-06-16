From: "AngryAnt" <AngryAnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.async-tkinter-loop: init at 0.8.1
Date: Fri, 16 Jun 2023 08:25:42 +0000
Message-ID: <235802.c1594308443@nixpkgs.nixlore.dev>
In-Reply-To: <235802@nixpkgs.nixlore.dev>
References: <235802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235802#issuecomment-1594308443
X-GitHub-Login: AngryAnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Am I missing something here which somehow makes the other package find this just fine, but has this test fail?
> 
> Isn't tkinter already included in the environment when called from another package?
> 
> It seems that this package implicitly depends on tkinter. https://github.com/insolor/async-tkinter-loop/blob/e8bae7b6606e959eefa1b82e86c08c794d66590f/async_tkinter_loop.py#L1-L3
> 
> We need tkinter as `propagatedBuildInputs`.

Ah I see! So `propagatedBuildInputs` is a python-packaging specific way to both specify a `buildInput` and also provide those packages along for any package which references the provider? IE referencing `async-tkinter-loop` would then make available both `async-tkinter-loop` and `tkinter` in the referencing python context? And my test package did not reveal this lack because it itself was already also specifying `tkinter` as a dependency?
