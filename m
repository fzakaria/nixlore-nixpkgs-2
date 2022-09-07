From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xdg/xdg-open: init
Date: Wed, 07 Sep 2022 10:05:04 +0000
Message-ID: <187293.c1239182533@nixpkgs.nixlore.dev>
In-Reply-To: <187293@nixpkgs.nixlore.dev>
References: <187293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187293#issuecomment-1239182533
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see how we're not duplicating upstream code here? We've now got a shell script that is supposed to do the same as upstream xdg-open and even uses the same mechanism internally but we need to maintain it separately.

The location of the code is not the problem, the fact that we've got a separate implementation of xdg-open at all is.

I think we should instead have a minimal patch that makes xdg-open detect our fhsenvs and treat them the same as flatpak. That's very simply to do. Perhaps even propose that patch upstream so we don't have to maintain it downstream.

Building a new implementation of xdg-open and then globally(!) switching it out to fix a bug in fhsenvs is not sustainable in my eyes.
