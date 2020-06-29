From: "zhenyavinogradov" <zhenyavinogradov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 13.0.1 -> 13.1.0
Date: Mon, 29 Jun 2020 06:17:38 +0000
Message-ID: <91239.c650945505@nixpkgs.nixlore.dev>
In-Reply-To: <91239@nixpkgs.nixlore.dev>
References: <91239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91239#issuecomment-650945505
X-GitHub-Login: zhenyavinogradov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update adds some executable called `sleep` to gitlab-runner derivation output, and it will shadow `sleep` from coreutils when gitlab-runner module is enabled (because the module adds the package to `environment.systemPackages`), probably breaking a lot of things (including the gitlab-runner module itself)

https://github.com/NixOS/nixpkgs/blob/7419b8dacc28ceb97fd7f327dd05c966ca744da6/nixos/modules/services/continuous-integration/gitlab-runner.nix#L446
