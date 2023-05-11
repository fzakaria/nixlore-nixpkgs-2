From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/darwin: set NIX_COREFOUNDATION_RPATH via hook
Date: Thu, 11 May 2023 00:41:29 +0000
Message-ID: <230870.c1542980792@nixpkgs.nixlore.dev>
In-Reply-To: <230870@nixpkgs.nixlore.dev>
References: <230870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230870#issuecomment-1542980792
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the test. That really helped. The approach I was taking didn’t work. I ended up adding a hook in final `extraBuildInputs` that gets dropped in a cross build. I’m building x86_64-darwin and aarch64-darwin now to confirm the hook works as expected and also plays nicely with the impure CoreFoundation’s own hook on x86_64-darwin.
