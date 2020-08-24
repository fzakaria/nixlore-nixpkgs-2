From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.qiskit: 0.19.6 -> 0.20.0 & update components
Date: Mon, 24 Aug 2020 20:38:22 +0000
Message-ID: <95713.c679353312@nixpkgs.nixlore.dev>
In-Reply-To: <95713@nixpkgs.nixlore.dev>
References: <95713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95713#issuecomment-679353312
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>
> the failure:
>
> ```
> =================================== FAILURES ===================================
> __________________________ TestOptimizers.test_p_bfgs __________________________
> 
> self = <test.aqua.test_optimizers.TestOptimizers testMethod=test_p_bfgs>
> 
>     def test_p_bfgs(self):
>         """ parallel l_bfgs_b test """
>         optimizer = P_BFGS(maxfun=1000)
>         res = self._optimize(optimizer)
> >       self.assertLessEqual(res[2], 10000)
> E       AssertionError: 44250 not less than or equal to 10000
> 
> test/aqua/test_optimizers.py:69: AssertionError
> ```
@jonringer this is probably another massively-parallel CPU issue... the test runs an optimizer that distributes across the cores (https://github.com/Qiskit/qiskit-aqua/blob/72a6fb3b40accfe18b77bfb8c811aa94a7afa443/qiskit/aqua/components/optimizers/p_bfgs.py#L90), which each run an optimization and the number of function evalutions are summed across the processes and assumed to be < 10000 in the test.

I'll open an upstream issue, but in the meantime I feel comfortable disabling this test to get this PR to pass since I've not had this issue locally or on the GitHub Actions build of my NUR repo.

EDIT: upstream issue. https://github.com/Qiskit/qiskit-aqua/issues/1214
