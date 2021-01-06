From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bladerf fails to build
Date: Wed, 06 Jan 2021 16:18:42 +0000
Message-ID: <108585.c755398717@nixpkgs.nixlore.dev>
In-Reply-To: <108585@nixpkgs.nixlore.dev>
References: <108585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108585#issuecomment-755398717
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to me a genuine error in the source. Live bladerf1.c:841 (and also bladerf2.c:283) reference `STATE_UNINITIALIZED`, but it should be `STATUS_UNINITIALIZED`. With `-Werror`, we stop the build on purpose. Luckily the typo is not of further consequence, since both values are numerically the same (both zero). I will try to report this to upstream.
