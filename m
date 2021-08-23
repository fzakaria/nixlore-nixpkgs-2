From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.pynacl: doesn't cross-compile
Date: Mon, 23 Aug 2021 00:37:30 +0000
Message-ID: <135149.c903360803@nixpkgs.nixlore.dev>
In-Reply-To: <135149@nixpkgs.nixlore.dev>
References: <135149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135149#issuecomment-903360803
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 It seems to be that every package that declares `cffi` in it's `propagatedBuildInputs` is failing to cross compile. If I put it in `nativeBuildInputs` it fails with another error though:
 ```
      > Executing pipInstallPhase
       > /build/PyNaCl-1.4.0/dist /build/PyNaCl-1.4.0
       > Processing ./PyNaCl-1.4.0-cp39-cp39-linux_armv6l.whl
       > Requirement already satisfied: cffi>=1.4.1 in /nix/store/lf0ydk1cjzgrsll3j3vx3yngmvmwcnrd-python3.9-cffi-1.14.5/lib/python3.9/site-packages (from PyNaCl==1.4.0) (1.14.5)
       > ERROR: Could not find a version that satisfies the requirement six (from pynacl) (from versions: none)
       > ERROR: No matching distribution found for six
```

Should I open another, conglomerate, issue for all the other packages?
