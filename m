From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.qiskit: 0.19.6 -> 0.20.0 & update components
Date: Mon, 17 Aug 2020 20:13:09 +0000
Message-ID: <95713.r468799623@nixpkgs.nixlore.dev>
In-Reply-To: <95713@nixpkgs.nixlore.dev>
References: <95713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95713#pullrequestreview-468799623
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, retworkx in `python-modules` needs to be changed since it's not a normal `buildPythonPackage`.

original:
```
  retworkx = callPackage ../development/python-modules/retworkx { };
```
correct:
```
  retworkx = toPythonModule(callPackage ../development/python-modules/retworkx { });
```
