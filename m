From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildNpmPackage: init
Date: Wed, 07 Sep 2022 17:59:48 +0000
Message-ID: <189539.c1239708398@nixpkgs.nixlore.dev>
In-Reply-To: <189539@nixpkgs.nixlore.dev>
References: <189539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189539#issuecomment-1239708398
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please also add flags the user can append to the `npm` invocations, stuff like `npmConfigureFlags` etc. 

I was testing this before and converted a derivation to the new builder, which required adding a flag to the `npm ci`. 

I'd suggest creating one for all invocations of `npm` to make this as extensible as possible. I'm not entirely sure about the naming of the flags though, since some phases invoke `npm` multiple times breaking the conventional `builderPhaseFlags` pattern.

That's something all other builders support as well (AFAIK at least).
