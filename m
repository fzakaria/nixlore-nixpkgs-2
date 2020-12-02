From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools.fakeNss: init
Date: Wed, 02 Dec 2020 20:52:59 +0000
Message-ID: <105685.r543227406@nixpkgs.nixlore.dev>
In-Reply-To: <105685@nixpkgs.nixlore.dev>
References: <105685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105685#pullrequestreview-543227406
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

FWIW, I've used very similar tricks multiple times in the past for the exact reason (`buildLayaredImage` not supporting `runAsRoot`) and I would be keen to have it included in `dockerTools`.

My main concern would be whether the values hardcoded would work with a variety of the programs or not (eg. some of them might want the home directory to exist). But we can always tweak those in future (unfortunately breaking the existing code), and they can always use `shadowSetup` if they have more complicated needs.

Reviewed-by: utdemir <utdemir@users.noreply.github.com>
