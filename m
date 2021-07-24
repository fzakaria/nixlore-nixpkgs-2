From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce that package argument defaults are applied, cleans up optional dependency convention
Date: Sat, 24 Jul 2021 11:44:53 +0000
Message-ID: <131271.c886041579@nixpkgs.nixlore.dev>
In-Reply-To: <131271@nixpkgs.nixlore.dev>
References: <131271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131271#issuecomment-886041579
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One problem with this is that the bar ? null has no effect, because pkgs.bar exists (it actually does!), meaning that when this file gets callPackage'd, pkgs.bar will override the default value. The fact that ? null is specified can be very confusing.

This is not necessarily always the case. It it possible the set containing the `callPackage` sometimes has it, and sometimes not, for example when there are different variants of the set. I can't think of any current example though. Cross sets maybe?
