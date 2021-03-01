From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: adapt eclib test expected output, revert cypari2 update
Date: Mon, 01 Mar 2021 15:53:40 +0000
Message-ID: <114747.c788057786@nixpkgs.nixlore.dev>
In-Reply-To: <114747@nixpkgs.nixlore.dev>
References: <114747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114747#issuecomment-788057786
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@omasanori @timokau @7c6f434c This is now ready for review. Note that I initially tried to upgrade to eclib 20210226, but this new version causes extra test failures so we must be careful to not let other people update it for the time being. I reported this at https://github.com/JohnCremona/eclib/issues/64, and the conclusion is that Sage requires a patch to set precision parameters properly under eclib 20210226.

The eclib 20210226 extra failures are:

```
sage -t --long --random-seed=0 /nix/store/k9x5qwik8cdr9vm782v5ha116j097qn4-sage-src-9.2/src/sage/schemes/elliptic_curves/ell_rational_field.py
**********************************************************************
File "/nix/store/k9x5qwik8cdr9vm782v5ha116j097qn4-sage-src-9.2/src/sage/schemes/elliptic_curves/ell_rational_field.py", line 1877, in sage.schemes.elliptic_curves.ell_rational_field.EllipticCurve_rational_field.?
Failed example:
    r, s, G = E.simon_two_descent(); r,s
Expected:
    (8, 8)
Got:
    After 10 attempts at enlargement, giving up!
    --points not proved 5-saturated,
    5-saturation failed!
    Failed to saturate MW basis at primes [ 5 ]
    5 After 10 attempts at enlargement, giving up!
    --points not proved 5-saturated,
    5-saturation failed!
    Failed to saturate MW basis at primes [ 5 ]
    5 After 10 attempts at enlargement, giving up!
    --points not proved 5-saturated,
    5-saturation failed!
    Failed to saturate MW basis at primes [ 5 ]
    (8, 8)
**********************************************************************
File "/nix/store/k9x5qwik8cdr9vm782v5ha116j097qn4-sage-src-9.2/src/sage/schemes/elliptic_curves/ell_rational_field.py", line 1883, in sage.schemes.elliptic_curves.ell_rational_field.EllipticCurve_rational_field.?
Failed example:
    E.simon_two_descent()
Expected:
    (2, 3, [(-1/4 : 2377/8 : 1), (323/4 : 1891/8 : 1)])
Got:
    5 (2, 3, [(-1/4 : 2377/8 : 1), (323/4 : 1891/8 : 1)])
**********************************************************************
1 item had failures:
   2 of  88 in sage.schemes.elliptic_curves.ell_rational_field.EllipticCurve_rational_field.?
    [849 tests, 2 failures, 195.74 s]
```
