From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.curio: Fix Linux build
Date: Tue, 28 Feb 2023 23:11:10 +0000
Message-ID: <218885.c1449069103@nixpkgs.nixlore.dev>
In-Reply-To: <218885@nixpkgs.nixlore.dev>
References: <218885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218885#issuecomment-1449069103
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there a downside to merging this?

My reasoning is that we can definitely reproduce the failure on Linux in our own environment for the exact same two tests which failed on Darwin.  This suggests that whatever issue affected Darwin can also strike on Linux even if it doesn't happen to strike on Hydra or your development environment specifically.

My guess is that those two tests are sensitive to some host environment impurity, so they should be disabled regardless.
