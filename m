From: "PhDyellow" <PhDyellow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] R: 4.0.4 -> 4.1.0
Date: Tue, 27 Jul 2021 01:58:12 +0000
Message-ID: <127798.c887148686@nixpkgs.nixlore.dev>
In-Reply-To: <127798@nixpkgs.nixlore.dev>
References: <127798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127798#issuecomment-887148686
X-GitHub-Login: PhDyellow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the code, the error, and the comments above the line that breaks on your phone, I think that the line is supposed to test numerical accuracy. It looks like the error means that the model didn't converge fast enough, and the step size went below `minFactor` triggering an error ("your model didn't fit, sorry").

Why is the x86 architecture behaving well, and the aarch64 architecture failing here? I have no idea. Someone from R core team might need to advise us.
