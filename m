From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Specifying multiple pythons results in collision
Date: Mon, 03 Oct 2022 12:26:05 +0000
Message-ID: <194090.c1265366101@nixpkgs.nixlore.dev>
In-Reply-To: <194090@nixpkgs.nixlore.dev>
References: <194090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/194090#issuecomment-1265366101
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Behind the scenes home-manager probably uses `buildEnv` to which you can pass the option to ignore collisions. I don't recommend it but it might be an acceptable work-around for you.

The reason is that we cannot depending on the environment we install to choose which symlinks we create. So either we say "let's link python3 to the latest python in Nixpkgs" or "let's not link at all" or "let's link all of them". The former is very arbitrary, and can result in unexpected behaviour. The second is problematic, because tools unfortunately search by `python`, so the latter was chosen.

I'm going to close this because there is nothing at the Nixpkgs side that can be done here.
