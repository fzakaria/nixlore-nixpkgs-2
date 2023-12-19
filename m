From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Tue, 19 Dec 2023 09:30:32 +0000
Message-ID: <251687.c1862412217@nixpkgs.nixlore.dev>
In-Reply-To: <251687@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#issuecomment-1862412217
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for looking at this! I started replying earlier and got interrupted, so lost my text, oh well.
I've had that happen on the web too, it sucks! Sometimes I remember to copy paste the text into my editor, continue there and then copy back. I often forget :)
> 
> Regarding how to work together -- I'm not fussy, adding commits on top of my branch somewhere that I can take (either a PR to my branch or just a stray branch somewhere, I can take the patches) is probably the most convenient for me. That'll work out somehow.

Yes, I want to either add commits on top of this PR or do a pull request on https://github.com/martinetd/nixpkgs/tree/cryptpad so that you can take patches from there. I'd prefer adding commits on top of this PR so the discussion can continue here, but I have no idea how to do that. I consider myself quite the git expert but this is something I haven't done yet (i.e. where I'm not the owner of the origin repo Nixos/nixpkgs here).
I already have a fork of nixpkgs from previous contributions at https://github.com/michaelshmitty/nixpkgs. I have done the following, but that does not work out:
```sh
# Add a remote to your nixpkgs fork to my nixpkgs fork
arrakis:~/code/nixpkgs [master]$ git remote add martinetd git@github.com:martinetd/nixpkgs.git
arrakis:~/code/nixpkgs [master]$ git fetch martinetd
# Checkout your cryptpad branch into a new local branch 'cryptpad' in my fork
arrakis:~/code/nixpkgs [master]$ git checkout -b cryptpad martinetd/cryptpad
# Rebased onto master like you asked and resolved the conflicts
arrakis:~/code/nixpkgs [cryptad]$ git rebase master
```
So now I have a local 'cryptpad' branch in my fork of nixpkgs rebased on latest origin master and containing your commits. Now I want to add on top of that. And then I want to either have my extra commits show up here or be able to open a PR on your fork to add them into your branch. But I can't seem to do that:
At https://github.com/michaelshmitty/nixpkgs/tree/cryptpad I only have the ability to open a new PR against origin nixpkgs, not your fork. I don't want to open a new PR, I want to add to this one or open a PR to your remote instead so you can compare and merge there.

I tried a few things, like pushing my branch to your fork, but that didn't work due to permission problems. I don't know if that's because this is not the right way to do it or if you have to allow contributors to your fork explicitly.

```sh
arrakis:~/code/nixpkgs [cryptpad]$ git push martinetd HEAD
ERROR: Permission to martinetd/nixpkgs.git denied to michaelshmitty.
fatal: Could not read from remote repository.

Please make sure you have the correct access rights
and the repository exists.
```
I really want to learn how to do this properly because it will help me contribute better in the future. So if anyone following this could help out, that would be awesome. @Janik-Haag I know you are very busy, but perhaps you could help me out? If I learn this I can help others. Plus I think many NixOS aficionados at CCC are going to love seeing Cryptpad back into nixpkgs!

> 
> For nginx config (simple vs complex), I'm running this on a very weak atom so every bit helps and I'm not quite sure about the 3000 simultaneous users (pages are already pretty slow to load with the "advanced" config!); but I agree we can do this in two steps. Let's go with simple config now and I can try to add static paths etc later the proper way.
> 
> For the RFC42 bit, I'm not sure what you've done with the snippet you pasted (which is why I'd prefer to see patches, I'd need to copy this out somewhere to take a diff myself and really low on time right now)... My opinion is that the cryptpad settings themselves (config.js generation) is good enough as is -- I agree if we could hide some of the paths somehow the documentation would be better but this isn't a priority for me, and having settings like this already allows for users to add settings I didn't prepare myself (which is what I understand of RFC42 -- this is easily extensible without touching the module). What we'd need to do is get rid of the `nginxConfig = ''...` snippet and do this through `services.nginx.virtualhosts.... = { ... }` instead, so settings can be properly processed/overridden as required.

Yes, forget my earlier pasted code. I know how to do it properly, but I want to put it in a commit and I would also like to know how to test this PR easily on one of my own servers.
> 
> My understanding is that this is the only piece of work that really needs to be sorted out before this can be merged?
Yes! There's a few more quirks to sort out like having both `mainDomain` and `sandboxDomain` used in the same virtualhost (if `sandboxDomain` is set) but other than that I think we're looking pretty good.
> 
> As I'm short of time I'd also appreciate if you could rebase the commits and update the release note for the current rl.md, but this isn't difficult if you've got the nginx config sorted out I can find a moment to do it.

I have time, but unfortunately I'm having to spend most of it on how to do the actual contribution instead of the code. That's why I want to learn this so I don't have this overhead on future contributions.
> 
> Cheers!

Again, thanks to you for bringing Cryptpad back!
