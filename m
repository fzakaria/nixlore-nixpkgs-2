From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] steam: many fixes
Date: Wed, 16 Feb 2022 21:49:10 +0000
Message-ID: <157907.c1042342710@nixpkgs.nixlore.dev>
In-Reply-To: <157907@nixpkgs.nixlore.dev>
References: <157907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157907#issuecomment-1042342710
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @jonringer, because of this merged PR https://github.com/NixOS/nixpkgs/pull/158276 Steam is not loading Vulkan when using Nvidia. I think this is happening because the steam helper verify if `/usr/share/vulkan/icd.d/nvidia_icd.json` exists, but after the PR https://github.com/NixOS/nixpkgs/pull/158276 it should check if `/share/vulkan/icd.d/nvidia_icd.x86_64.json` at this line https://github.com/NixOS/nixpkgs/blob/f34c1a053a80cab898e1921f22543cf82ac465a7/pkgs/games/steam/fhsenv.nix#L215
