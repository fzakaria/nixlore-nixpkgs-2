From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isabelle: Prebuild HOL session
Date: Wed, 19 Jan 2022 16:14:39 +0000
Message-ID: <154272.c1016627649@nixpkgs.nixlore.dev>
In-Reply-To: <154272@nixpkgs.nixlore.dev>
References: <154272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154272#issuecomment-1016627649
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The approach of #115339 does not work any more with Isabelle2021-1. To fix the error it would require recompiling the `isabelle_setup` component and I have not found out how.

I think you might be right, I tried forward porting that commit but also ran into a build failure.

> The HOL build needs the bash input.

That might be true, but you're not actually adding bash as an input, though. You're only adding it as a derivation parameter, but you're not using it anywhere in the derivation, so the parameter is not necessary.

I think `stdenv` already includes bash anyway, so there should be no need to add bash as a `buildInput`.
