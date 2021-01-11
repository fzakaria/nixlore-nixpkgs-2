From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow_2: 2.3.2 -> 2.4.0
Date: Mon, 11 Jan 2021 17:23:50 +0000
Message-ID: <108923.c758101116@nixpkgs.nixlore.dev>
In-Reply-To: <108923@nixpkgs.nixlore.dev>
References: <108923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108923#issuecomment-758101116
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The latest run no longer breaks on python38. However python37 still breaks. I would say either add the typing-extensions or disable python3.7.
> 
> Did you do the latest run on [69d1e62](https://github.com/NixOS/nixpkgs/commit/69d1e62b36bf1b65754acfd3a6f343b6b919dd25) commit? (= the last update to PR done yesterday?) It already includes "typing-extensions" fix and with this fix on my machine `python37Packages.tensorflow_2` builds fine both for CUDA and non-CUDA configurations.
> 
> > This is the error log for python3.7-tensorflow: [gist.github.com/Mic92/91fa5319eaf143d7da8ada7d6c21b928](https://gist.github.com/Mic92/91fa5319eaf143d7da8ada7d6c21b928)
> 
> That error log looks quite strange: it references "tensorflow_cpu-2.1.0" whereas this PR is for tensorflow 2.4.0. Looking through Nixpkgs sources, it seems that the binary version of TensorFlow (the one available as `pythonPackages.tensorflow-bin`) uses version 2.1.0 indeed and is currently broken: it expects `gast=0.3.2` whereas the current version of gast in Nixpkgs master is `0.4.0`. Version 2.1.0 is also quite outdated (2020-01-08, that's now more than a year ago) and is very likely to be broken now due to multiple other dependencies versions mismatches (gast just happened to be the first one that triggered the error).
> 
> My best guess is that because this PR touches `tensorflow-estimator_2` and `tensorflow-tensorboard_2` (which are also the dependencies for `tensorflow-bin`), `tensorflow-bin` is pulled in for the build as well - but it was already broken before due to dependencies versions mismatches.
> 
> Shall I add in this PR `disabled` attribute to `tensorflow-bin` derivation with an explanation of the issue to cut `tensorflow-bin` from the build dependencies and so that any packages explicitly depending on `tensorflow-bin` (if there are any) can be detected as broken?

I used nixpkgs-review, which merges your PR into the latest master. But maybe this log is from the wrong build?
