From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] otel-cli: init at 0.0.20
Date: Mon, 19 Dec 2022 01:42:53 +0000
Message-ID: <203582.c1356964861@nixpkgs.nixlore.dev>
In-Reply-To: <203582@nixpkgs.nixlore.dev>
References: <203582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203582#issuecomment-1356964861
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ofborg is reporting test failures on darwin.

there are several users that report that `otel-cli` works for them on darwin, and I can confirm the same about basic functionality. since I was unable to find the exact failure, Iam tempted to set `doCheck = !stdenv.IsDarwin`; thoughts?

EDIT: after a bit of testing the failure went away, and I cannot see the error again, so I assume there was an issue with my non-nix testing, since it now reliably succeeds.

that said, the nix based failures are consistent, and if I remove the `substituteInPlace` (which is required for linux), it starts working on darwin (likely due to the leakiness of `sandbox = false`). as such, I am tempted to try and merge it as is, assuming ofborg is happy, where we leave off `getent` for darwin.
