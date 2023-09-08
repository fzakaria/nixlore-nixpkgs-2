From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] android.env.buildGradleApp: Reinit
Date: Fri, 08 Sep 2023 21:06:37 +0000
Message-ID: <254082.c1712222462@nixpkgs.nixlore.dev>
In-Reply-To: <254082@nixpkgs.nixlore.dev>
References: <254082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254082#issuecomment-1712222462
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't know how this is supposed to be used.

I tried

```nix
{ pkgs ? import ./. { config = { android_sdk.accept_license = true; }; } }:

pkgs.androidenv.buildGradleApp {
  name = "test";

  gradleTask = "build";

  src = pkgs.fetchFromGitHub {
    owner = "mikevoxcap";
    repo = "gradle-hello-world";
    rev = "308e8972c2bcd0ad1b306ee32786489db74628e7";
    hash = "sha256-jKKIZf+WDz3cGKaHj45/N8SbkfKwnJtp9KhQvlqcEyY=";
  };

  #src = pkgs.fetchFromGitHub {
  #  owner = "jabedhasan21";
  #  repo = "java-hello-world-with-gradle";
  #  rev = "f5eab08edf1ec9e1b8e15f032afe42216400433d";
  #  hash = "sha256-XUkuRya9hXYVFm3p9KalLRmCUL61H/YyWswd+jIXnSI=";
  #};
}

```
and both src fail

https://github.com/search?q=gradleTask+%3D+language%3Anix&type=code
