From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootstrap-tools: disable iconv for the `hello` test
Date: Tue, 08 Feb 2022 01:01:42 +0000
Message-ID: <158517.c1032103988@nixpkgs.nixlore.dev>
In-Reply-To: <158517@nixpkgs.nixlore.dev>
References: <158517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158517#issuecomment-1032103988
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strangely enough, the test job is included for x86_64-darwin:

https://github.com/NixOS/nixpkgs/blob/60c52a73f1d5858020ac4f161cd5bf1c9650f8b8/pkgs/top-level/release.nix#L184

but not for aarch64-darwin

https://github.com/NixOS/nixpkgs/blob/60c52a73f1d5858020ac4f161cd5bf1c9650f8b8/pkgs/top-level/release.nix#L194-L195

It could be because it still uses cross compilation:

https://github.com/NixOS/nixpkgs/blob/60c52a73f1d5858020ac4f161cd5bf1c9650f8b8/pkgs/top-level/release.nix#L192

(notice how https://hydra.nixos.org/eval/1742780?filter=stdenvBootstrapTools&compare=1742696&full= is built on x86_64-darwin)
