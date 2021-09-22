From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/trafficserver: avoid builtins.readFile
Date: Wed, 22 Sep 2021 18:33:14 +0000
Message-ID: <138964.c925185876@nixpkgs.nixlore.dev>
In-Reply-To: <138964@nixpkgs.nixlore.dev>
References: <138964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138964#issuecomment-925185876
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main reason is that Hydra performs all evaluations in restricted mode (for security and purity reasons), so the module fails to evaluate. This means the `nixosTests.trafficserver` was never run automatically and (hypotetically) it could not have been included into the `tested` jobset.
