From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] secretive: init at 2.3.0
Date: Wed, 25 Jun 2025 20:17:35 +0000
Message-ID: <231030.c3006024263@nixpkgs.nixlore.dev>
In-Reply-To: <231030@nixpkgs.nixlore.dev>
References: <231030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231030#issuecomment-3006024263
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lassulus I think having more binary repacks clutters the package set and they are better left downstream with solutions such as [brew-nix](https://github.com/BatteredBunny/brew-nix) and [nix-homebrew](https://github.com/zhaofengli/nix-homebrew). In the case of Secretive, we also cannot build it with Nix and directly use the Nix-built artifacts due to signing requirements.

Additionally, GUI apps built with Nix do not interact well with the macOS security model where permissions are attached to the signing identities of apps. Normally, app bundles should contain all non-system dependencies (libraries and resources like JavaScript code) required for the apps to function and notarized bundles are protected so even root processes (including nix-daemon) cannot tamper with them without special permissions. It is difficult to achieve the same trust model with Nix.
