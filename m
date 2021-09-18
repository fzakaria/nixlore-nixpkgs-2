From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python39Packages.qiskit-aqua fails build/test: = 2 failed, 1492 passed
Date: Sat, 18 Sep 2021 09:13:28 +0000
Message-ID: <138384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138384
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python39Packages.qiskit-aqua` fails build as: https://hydra.nixos.org/build/153076928
```

=================================== FAILURES ===================================
_______________ TestSineIntegral.test_iqae_confidence_intervals ________________

self = <test.aqua.test_amplitude_estimation.TestSineIntegral testMethod=test_iqae_confidence_intervals>

    def test_iqae_confidence_intervals(self):
        """End-to-end test for the IQAE confidence interval."""
        n = 3
        qae = IterativeAmplitudeEstimation(0.1, 0.01, state_preparation=SineIntegral(n))
        expected_confint = [0.19840508760087738, 0.35110155403424115]
    
        # statevector simulator
        result = qae.run(self._statevector)
        self.assertGreater(self._statevector.time_taken, 0.)
        self._statevector.reset_execution_results()
        confint = result.confidence_interval
        # confidence interval based on statevector should be empty, as we are sure of the result
        self.assertAlmostEqual(confint[1] - confint[0], 0.0)
        self.assertAlmostEqual(confint[0], result.estimation)
    
        # qasm simulator
        shots = 100
        result = qae.run(self._qasm(shots))
        confint = result.confidence_interval
>       self.assertEqual(confint, expected_confint)
E       AssertionError: Lists differ: [0.19840508760087455, 0.35110155403424403] != [0.19840508760087738, 0.35110155403424115]
E       
E       First differing element 0:
E       0.19840508760087455
E       0.19840508760087738
E       
E       - [0.19840508760087455, 0.35110155403424403]
E       ?                  ^^^                  ^^^
E       
E       + [0.19840508760087738, 0.35110155403424115]
E       ?                  ^^^                  ^^^
```
### Notify maintainers

@drewrisinger

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: python39Packages.qiskit-aqua
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138384
