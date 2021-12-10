From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] athens: init at 2.0.0-beta.3
Date: Fri, 10 Dec 2021 01:29:03 +0000
Message-ID: <148026.c990497882@nixpkgs.nixlore.dev>
In-Reply-To: <148026@nixpkgs.nixlore.dev>
References: <148026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148026#issuecomment-990497882
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > One small note: this is missing an or throw unsupported system to evaluate cleanly on every platform.
> 
> But we have `platforms = builtins.attrNames srcs;` (that's actually `platforms = [ "x86_64-linux" "x86_64-darwin" "aarch64-darwin" ];`). Why it's needed to throw unsupported system?

platforms is only relevant if the package builds on the platform. It should eval on any platform regardless of that and without the or it will fail on other platforms with a syntax errror.
