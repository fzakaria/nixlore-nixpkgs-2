From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "cmake: only set output paths with multiple outputs"
Date: Wed, 15 Jul 2020 05:48:06 +0000
Message-ID: <92298.c658559525@nixpkgs.nixlore.dev>
In-Reply-To: <92298@nixpkgs.nixlore.dev>
References: <92298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92298#issuecomment-658559525
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, turns out the revert of "cmake: only set output paths with multiple outputs" also undid the fix for which https://github.com/NixOS/nixpkgs/pull/91277 was created in the first place. This is because the re-introduced emptying of `setOutputFlags` disables the function that actually sets `shareDocName`. And even if we remove `setOutputFlags=`, it will still not be set for single-output derivations.
