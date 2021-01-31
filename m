From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideAttrs on kernel derivation loses passthru values
Date: Sun, 31 Jan 2021 23:33:35 +0000
Message-ID: <111504.c770471914@nixpkgs.nixlore.dev>
In-Reply-To: <111504@nixpkgs.nixlore.dev>
References: <111504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111504#issuecomment-770471914
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Short explanation: `extendDerivation` updates the derivation without updating all the override functions. So `.overrideAttrs` still points to the one from `kernel`. So once you call that, all the changes from `extendDerivation` are undone.
