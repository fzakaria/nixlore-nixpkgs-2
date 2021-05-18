From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixFlakes: enable flakes
Date: Tue, 18 May 2021 17:59:01 +0000
Message-ID: <120141.c843406090@nixpkgs.nixlore.dev>
In-Reply-To: <120141@nixpkgs.nixlore.dev>
References: <120141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120141#issuecomment-843406090
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not happy about this change and I think we should revert it. Usage of the `nixFlakes` attribute obscures the fact that it's an experimental feature. Providing a `nixExperimental` attribute (which people will inevitably start using on their production machines) makes it *too easy* to enable all experimental features, when you should explicitly opt in to the features that you want to try out.

Also, upstream Nix doesn't provide a "enable all experimental features" patch so neither should Nixpkgs.
