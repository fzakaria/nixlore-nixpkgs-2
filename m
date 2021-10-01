From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] common-updater-scripts: fixes
Date: Fri, 01 Oct 2021 21:14:36 +0000
Message-ID: <139913.c932579811@nixpkgs.nixlore.dev>
In-Reply-To: <139913@nixpkgs.nixlore.dev>
References: <139913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139913#issuecomment-932579811
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reviews, I've applied the suggestions now.

Things I have tested:
- Updating `calibre` by running `pkgs/common-updater/scripts/update-source-version calibre 5.28.0` now works on both `nixStable` and `nixUnstable`.

- The version check will continue working after Nix 2.4's release (`builtins.nixVersion` currently returns `2.4pre...`, this will change to just `2.4...`). 

  Verified by running:
  ```
  nix-repl> builtins.compareVersions "2.4pre" "2.4" == 1       
  false
  ```
  This means that release versions are not considered older than pre-release versions, thus also running the correct command on stable Nix in the future.
