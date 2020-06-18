From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bluez has a flaky test
Date: Thu, 18 Jun 2020 13:07:56 +0000
Message-ID: <91011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91011
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I rebuilt bluez a couple of times locally during a bisect, and one time it failed out of the blue. Worked on a second try. Unfortunately I didn't store the log before overwriting it with the retry, but it was some midi-related test that failed. The hydra [builds](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.bluez.x86_64-linux) seem to indicate that the bug is happening there too, roughly every 10 builds (the sample size is much too small to say that with any statistical relevance though). Somebody seems to be restarting those tests, so no logs there either.


If nobody has the motivation to fix this (I won't work on it), maybe we should revert b5a3336f57a863d31e186c2626fa83d3733648b7. Beats having flaky errors and regularly restarting hydra builds.

**To Reproduce**

Rebuild `bluez` a couple of times I suppose.

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

CC'ing a couple of people who have touched `bluez` recently(ish) since there is no maintainer: @matthewbauer, @bhipple, @worldofpeace.

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91011
