From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty: 0.26.5 -> 0.27.0
Date: Thu, 02 Feb 2023 03:02:48 +0000
Message-ID: <213978.c1413083648@nixpkgs.nixlore.dev>
In-Reply-To: <213978@nixpkgs.nixlore.dev>
References: <213978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213978#issuecomment-1413083648
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't checked this package but common problem when not using `buildGo*` is `go` ends up in the runtime closure, if it isn't needed at runtime I'd suggest setting `disallowedReferences = [ go ];` same as `buildGo*`.

May need to set `-mod=vendor` `-trimpath` GOFLAGS and handle CGO as well depending on upstream does.
