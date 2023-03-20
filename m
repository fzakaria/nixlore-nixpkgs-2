From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balena-cli: fix linux binary with patchelf
Date: Mon, 20 Mar 2023 15:33:19 +0000
Message-ID: <222139.c1476456393@nixpkgs.nixlore.dev>
In-Reply-To: <222139@nixpkgs.nixlore.dev>
References: <222139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222139#issuecomment-1476456393
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Would be nice to add a version test because as version was failing before (I tried to test it). So if something changes, that is a simple way to have some testing going on to warn.
> 
> Absolutely!
> 
> Would it be best to include this as a `passthru.tests` using https://ryantm.github.io/nixpkgs/contributing/coding-conventions/#ssec-inline-package-tests-writing https://ryantm.github.io/nixpkgs/builders/testers/#chap-testers
> 
> Or should it be included as a `postInstallCheck`?
> 
> I'm inclined towards the former, but while I have been experimenting, it seems that `passthru` does not prevent the package from building if the version fails

Version test is added to `passthru.tests`. It won't affect builds. (for good reasons) But nixpkgs-review and hydra runs it.

https://nixos.org/manual/nixpkgs/stable/#tester-testVersion
