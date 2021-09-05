From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudatoolkit_11_{3,4}: init at 11.{3,4}.1
Date: Sun, 05 Sep 2021 05:38:21 +0000
Message-ID: <136655.c913090465@nixpkgs.nixlore.dev>
In-Reply-To: <136655@nixpkgs.nixlore.dev>
References: <136655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136655#issuecomment-913090465
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I actually wasn't planning on updating the `cudatoolkit_11` alias in this PR since it may have cudnn/etc conflicts.

I'd say, don't update it in this PR, just introduce the new toolkit versions. Then a separate PR for cuDNN and then finally a third (or added to the cuDNN PR) to update the aliases.

IMO it also only makes sense to update the aliases after checking that major libraries (PyTorch, Tensorflow if it buidls) work correctly. It would be bad if something major like PyTorch doesn't work with our default CUDA 11.
