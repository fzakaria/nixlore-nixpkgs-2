From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Tue, 09 Jun 2020 08:11:39 +0000
Message-ID: <89388.c641112445@nixpkgs.nixlore.dev>
In-Reply-To: <89388@nixpkgs.nixlore.dev>
References: <89388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89388#issuecomment-641112445
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this `gitMinimal` fix we're running into a bit of hydra issue.  When you fix a fixed-output derivation (`fetchgit` here), the output remains the same... therefore Hydra reuses the old build instead of creating a new one, and restarting that build naturally uses the first derivation that created it.
