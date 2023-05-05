From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Not specifying ACME e-mail address produces vague error
Date: Fri, 05 May 2023 20:32:55 +0000
Message-ID: <230161.c1536750976@nixpkgs.nixlore.dev>
In-Reply-To: <230161@nixpkgs.nixlore.dev>
References: <230161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230161#issuecomment-1536750976
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, this is [supposed to be asserted upon](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/acme/default.nix#L793-L800) and present a nice error. There must be an evaluation order problem here.

We're probably only seeing this now due to [this change](https://github.com/NixOS/nixpkgs/pull/227232/files#diff-f72bfee4e4288266759893ea9ae9b14380c9169157e61dae1a35132757b387e0L490).
