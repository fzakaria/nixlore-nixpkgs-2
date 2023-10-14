From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages: GPU-enabled tests
Date: Sat, 14 Oct 2023 12:37:56 +0000
Message-ID: <225912.c1762883674@nixpkgs.nixlore.dev>
In-Reply-To: <225912@nixpkgs.nixlore.dev>
References: <225912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225912#issuecomment-1762883674
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be an idea to work on creating runnable tests for gpu-enabled applications as a separate issue to actually running those tests.

Suppose you define a list on `passthru.gpuTests` that, when executed, check whether the functionality is working correctly. You could then execute these tests manually on the host gpu at the beginning and transition to either executing the tests in a derivation with a build-hook or executing them in a nixos tests with a passthrough gpu. 

The tests themselves would remain the same regardless of the final solution.
