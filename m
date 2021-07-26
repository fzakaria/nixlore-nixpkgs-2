From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] R: 4.0.4 -> 4.1.0
Date: Mon, 26 Jul 2021 22:20:47 +0000
Message-ID: <127798.c887066749@nixpkgs.nixlore.dev>
In-Reply-To: <127798@nixpkgs.nixlore.dev>
References: <127798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127798#issuecomment-887066749
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is working fine on x86_64-{linux,darwin}, but unfortunately `tests/Examples/stats-Ex.R` fails on aarch64-linux. I tried compiling it on my Android phone (the only aarch64 machine I have access to), and got an error on [this test line](https://github.com/wch/r-source/blob/trunk/tests/Examples/stats-Ex.Rout.save#L11156) with the following log:
```
>    (nlm2 <- update(nlmod, control = list(tol = 8e-8, nDcentral=TRUE), trace=TRUE))
Warning in nls(formula = y ~ Const + A * exp(B * x), algorithm = "default",  :
  No starting values specified for some parameters.
Initializing ‘Const’, ‘A’, ‘B’ to '1.'.
Consider specifying 'start' or using a selfStart model
1017460.306    (4.15e+02): par = (1 1 1)
758164.7503    (2.34e+02): par = (13.42031396 1.961485 0.05947543745)
269506.3540    (3.23e+02): par = (51.75719815 -13.09155955 0.84286077)
68969.21898    (1.03e+02): par = (76.00069849 -1.935226735 1.019085799)
633.3672232    (1.29e+00): par = (100.3761515 8.624648411 5.104490265)
151.4400213    (9.39e+00): par = (100.6344391 4.913490983 0.2849209582)
53.08739799    (7.24e+00): par = (100.6830407 6.899303325 0.4637755078)
1.344478631    (5.97e-01): par = (100.0368306 9.897714142 0.5169294937)
0.9908415908   (1.55e-02): par = (100.0300625 9.9144191 0.5023516843)
0.9906046057   (1.84e-05): par = (100.0288724 9.916224018 0.5025207337)
0.9906046054   (9.94e-08): par = (100.028875 9.916228366 0.50252165)
0.9906046054   (8.70e-08): par = (100.028875 9.916228369 0.5025216506)
0.9906046054   (8.68e-08): par = (100.028875 9.916228369 0.5025216506)
Error in nls(formula = y ~ Const + A * exp(B * x), algorithm = "default",  : 
  step factor 0.000488281 reduced below 'minFactor' of 0.000976562
Calls: update -> update.default -> eval -> eval -> nls
Execution halted
```
I can't be sure ofBorg is seeing the same error, since the logs don't get printed, but at least it fails on the same file. Either way, I don't know enough about R to diagnose the error above, so any suggestions would be greatly appreciated.

Since creating an R Bugzilla account requires approval, I'll try tagging @mmaechler, who I believe introduced this test a few months ago, in case he knows if this is a known aarch64 failure. Hopefully this isn't too rude :)
