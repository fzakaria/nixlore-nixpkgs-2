From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: eigen: Header files should be in $out/include not $out/include/eigen3
Date: Sat, 08 Jul 2023 07:38:00 +0000
Message-ID: <241517.c1626897575@nixpkgs.nixlore.dev>
In-Reply-To: <241517@nixpkgs.nixlore.dev>
References: <241517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241517#issuecomment-1626897575
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't using the subdir an upstream decision? I don't think we should aim for never needing to get compiler flags from pkg-config, as that would duplicate info between nixpkgs and upstream.

Now that I think of it, could/should we make a setup hook that copies pkg-config flags to the nixpkgs compiler wrappers? That would be DRY and fix this general issue. Not sure if/what downsides there are.
