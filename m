From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/test-driver: Run commands with pipefail set
Date: Fri, 04 Jun 2021 15:36:51 +0000
Message-ID: <125683.c854820672@nixpkgs.nixlore.dev>
In-Reply-To: <125683@nixpkgs.nixlore.dev>
References: <125683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125683#issuecomment-854820672
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfc  A concrete example where running without this could create a false positive is in the test introduced in #125404, where if the `curl` command fails, the whole pipeline still succeeds because `jq` returns zero when given empty input. This should also apply to https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/discourse.nix and https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/keycloak.nix for the same reason.
