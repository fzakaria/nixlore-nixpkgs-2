From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] teamviewer: fix #96633, #44307 and #97148 + 15.15.5 -> 15.18.5 -> 15.22.3
Date: Tue, 12 Oct 2021 23:33:26 +0000
Message-ID: <140076.c941743702@nixpkgs.nixlore.dev>
In-Reply-To: <140076@nixpkgs.nixlore.dev>
References: <140076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140076#issuecomment-941743702
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > to test the module [nixos.wiki/wiki/Nixpkgs/Reviewing_changes#Modules](https://nixos.wiki/wiki/Nixpkgs/Reviewing_changes#Modules)
> > 
> > 
> > I agree that it would be a great idea to add some testing to this brittle module. Wouldn't it be better to introduce this module testing as a separate PR? It seems to be like quite a job to test this module properly and would delay this PR which fixes major issues. I pretty much exhausted the time I can spend on open source contributions at this time.
> 
> the wiki page shows how a user can test a module (which it seems that you did), not how to write automatic tests for it

@Artturin:

Ok, I assumed you meant automated testing and did not even click the link. Yes I was aware of the `disableModule` trick but thanks for the link anyway.

I do think it might ease maintenance if we had some level of automated testing to at least prevent the usual version upgrade without manual testing I observed in the past or the dependency update that crash us at runtime. I think something like this might do well:

1. Launch the service and ensure its status is as expected with no more log entries than what's usual.
2. Launch the client.
3. With some gui automation tool: 
     1. Accept the eula.
     2. Wait a bit.
     3. Check that an id and pw fields are filled.
     4. Launch *Help -> About" and check that we have a "TeamViewer ID".
4. Maybe parse some logs under `/var/lib/teamviewer` to make sure that we can detect nothing fatal / bad.
