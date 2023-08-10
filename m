From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cni: Cannot use it as nomad plugin
Date: Thu, 10 Aug 2023 07:42:21 +0000
Message-ID: <247218.c1672723948@nixpkgs.nixlore.dev>
In-Reply-To: <247218@nixpkgs.nixlore.dev>
References: <247218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247218#issuecomment-1672723948
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This isn't a nix issue, CNI is a special type of plugin (as you've found in the issue you've referenced), and `cni` and `cni-plugins` are two different packages. The module documentation specifically suggests placing `cni-plugins` in the extra packages option to add it to Nomad's path. There's also nothing inherently wrong with referencing an attribute of another package in the module - as it gets updated, so will the referenced store path.
