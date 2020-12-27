From: "expelledboy" <expelledboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BUG: Linking issue in qrupdate, used by octave, on darwin
Date: Sun, 27 Dec 2020 18:48:23 +0000
Message-ID: <107747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107747
X-GitHub-Login: expelledboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Linking issue in qrupdate, used by octave, on darwin.

Possibly effected by https://georgegarside.com/blog/macos/vector-magic-crash-el-capitan/

**To Reproduce**

`./bug.m`

```octave
data = [1,2,3;4,5,6];

X = data(:, [1, 2]);
y = data(:, 3);

[m, n] = size(X);
X = [ones(m, 1) X];

function g = sigmoid(z)
  g = 1 ./ (1 + e.^-z);
end

function [J, gradient] = costFunction(theta, X, y)
  % Number of training examples
  m = length(y);
  % Cost w/r theta
  h = sigmoid(X * theta);
  J = 1/m * (-y' * log(h) - (1-y)' * log(1-h));
  % Partial derivative w/r theta
  gradient = 1/m * X' * (h  - y);
end

% Initialize fitting parameters
initial_theta = zeros(n + 1, 1);

options = optimset('GradObj', 'on', 'MaxIter', 400);

[theta, cost] = fminunc(@(t)(costFunction(t, X, y)), initial_theta, options);
```

```sh
nix-env -iA nixpkgs.octave
octave

octave:1> bug
dyld: lazy symbol binding failed: Symbol not found: _dlartg_
  Referenced from: /nix/store/f50n1ji02mj7ilk6ksvhc8ay0ql65v0y-qrupdate-1.1.2/lib/libqrupdate.1.dylib
  Expected in: /System/Library/Frameworks/Accelerate.framework/Versions/A/Frameworks/vecLib.framework/Versions/A/libBLAS.dylib

dyld: Symbol not found: _dlartg_
  Referenced from: /nix/store/f50n1ji02mj7ilk6ksvhc8ay0ql65v0y-qrupdate-1.1.2/lib/libqrupdate.1.dylib
  Expected in: /System/Library/Frameworks/Accelerate.framework/Versions/A/Frameworks/vecLib.framework/Versions/A/libBLAS.dylib
```

**Notify maintainers**

@doronbehar 

**Metadata**
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.8`
 - channels(root): `"darwin, home-manager, nixpkgs-21.03pre250093.0da76dab4c2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module:
  octave
  qrupdate
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107747
