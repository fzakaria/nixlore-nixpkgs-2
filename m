From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq_8_14: init at 8.14+rc1
Date: Mon, 04 Oct 2021 09:49:37 +0000
Message-ID: <138274.c933322839@nixpkgs.nixlore.dev>
In-Reply-To: <138274@nixpkgs.nixlore.dev>
References: <138274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138274#issuecomment-933322839
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Now, what I don't understand is what is the difference that made `/nix/store/sq9wmdfqyppqbhzfrhqv1sc7i03a8f1q-coq-8.14+rc1.drv` build successfully in https://github.com/coq-community/coq-nix-toolbox/runs/3730072982?check_suite_focus=true but consistently fail in other runs (like the two linked above).

I'm thinking the explanation might simply be that the archive to download is the same on Linux and Darwin. So it suffices that the archive has already been downloaded on Linux and cached in NixOS official cache (or some Cachix) to make it available to derivations building Coq on Darwin. If that's the case, then it alleviates the problem for users (and explains that it wasn't noticed when running CI with the coq-community Cachix, which already contained the derivation output on Linux).

Does that make sense?

In any case, this issue does not seem to be a regression from 8.14 but rather a problem that was introduced with the switch from `fetchTarball` to `fetchzip` in #105877. We should discuss how to resolve it independently of this PR which has been delayed for too long already.

@vbgl Do you agree?
