From: "Adam-D-Lewis" <Adam-D-Lewis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VScode-fhs alters Terminal such that julia-bin segfaults
Date: Fri, 19 Aug 2022 04:03:43 +0000
Message-ID: <181950.c1220224318@nixpkgs.nixlore.dev>
In-Reply-To: <181950@nixpkgs.nixlore.dev>
References: <181950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181950#issuecomment-1220224318
X-GitHub-Login: Adam-D-Lewis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing something similar but with vscode-fhs and flutter.  Running `flutter` inside the vs code terminal results in `Segmentation fault (core dumped)`.  I tried installing flutter inside fhsWithPackages (as seen below) and just installing flutter separately, but neither way fixed the issue.
```
  programs.vscode = {
    enable = true;
    package = pkgs.vscode.fhsWithPackages (ps: with ps; [
      unstable.flutter
      unstable.dart
      android-tools
      android-studio
    ]);
  };
```
