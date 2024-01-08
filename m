From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Mon, 08 Jan 2024 21:10:57 +0000
Message-ID: <190129.c1881827194@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1881827194
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do have one fix for a race condition with patching the packages, but I've only ever seen that when emulating aarch64.

nixpkgs-review pr 190129 also fails for me with 6 failed packages (including dotnet8Packages.sdk), but building dotnet8Packages.sdk manually using nix-build succeeds (on x86_64-linux). Definitely smells racy.

> I'm able to test aarch64 (extremely slowly) with qemu. Anyone have any suggestions for testing darwin without any compatible hardware?

x86_64-darwin, aarch64-darwin: https://nix-community.org/community-builder/
aarch64-linux: https://github.com/NixOS/aarch64-build-box

Oracle cloud apparently offers free aarch64-linux vms: https://discourse.nixos.org/t/nixos-on-free-oracle-cloud-arm-a1/17474

You can also use github actions for non-interactive tests: https://github.com/raphaelr/pain/blob/x/.github/workflows/x.yml
