From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: append $ORIGIN to Runpaths
Date: Fri, 14 Apr 2023 09:44:06 +0000
Message-ID: <226038.c1508242646@nixpkgs.nixlore.dev>
In-Reply-To: <226038@nixpkgs.nixlore.dev>
References: <226038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226038#issuecomment-1508242646
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And more on the feature creep, another feature I still crave for is being able to pass an attrset with the extra needed/extra runpaths to a derivation. Sort of

```nix
mkDerivation {
  elfEnsureNeeded = {
    "$out/lib/libnvrtc.so" = "libnvrtc-builtins.so";
  };
  elfEnsureRunpath = {
    "**/*.so" = addOpenGLRunpath.driverLink;
    "$out/lib/*.so" = "${placeholder "out"}/lib";
  };
  ...
}
```
