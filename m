From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module system: detect and report erroneous diamond dependency
Date: Mon, 08 May 2023 02:29:54 +0000
Message-ID: <215496.c1537652910@nixpkgs.nixlore.dev>
In-Reply-To: <215496@nixpkgs.nixlore.dev>
References: <215496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215496#issuecomment-1537652910
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's the final application flake's responsibility to ensure diamond dependencies reference the same copy of the module by specifying `follows`. However, when the module is a function, it cannot be deduplicated even if the application properly uses `follows`.
