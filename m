From: "V3ntus" <V3ntus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Wed, 03 Apr 2024 02:48:34 +0000
Message-ID: <230623.c2033434518@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-2033434518
X-GitHub-Login: V3ntus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone in the NixOS wilderness who's still interested, my attempt at trying to get the agent working is here: https://github.com/V3ntus/nixpkgs/blob/wazuh-agent/pkgs/tools/security/wazuh/default.nix

I am but a beginner as well though. Main issues at hand:
- `install.sh` needs to be run as root: Either we eliminate `install.sh` and manage the installation and build manually, or maybe there's some weird way to give it "root" access
- `configurePhase` needs to not be hardcoded and should be given service options. But this is the baseline to get `install.sh` to run headless
