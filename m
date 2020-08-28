From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tensorflow: update to 2.3.0
Date: Fri, 28 Aug 2020 05:20:49 +0000
Message-ID: <95824.c682331062@nixpkgs.nixlore.dev>
In-Reply-To: <95824@nixpkgs.nixlore.dev>
References: <95824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95824#issuecomment-682331062
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not sure what is or isn't noise:

Seems like all of these are misfires because nixpkgs-review believes that the `tensorflow` attribute is also affected by this PR? It seems like we are not really using Tensorflow 2 anywhere yet:

```
❯ git grep tensorflow_2
pkgs/top-level/python-packages.nix:  tensorflow_2 = self.tensorflow-build_2;
❯ git grep tensorflow-build_2
pkgs/servers/home-assistant/parse-requirements.py:    "tensorflow-build_2": "tensorflow",
pkgs/top-level/python-packages.nix:  tensorflow-build_2 = callPackage ../development/python-modules/tensorflow/2 {
pkgs/top-level/python-packages.nix:  tensorflow_2 = self.tensorflow-build_2;
```

(Unless I missed something)
