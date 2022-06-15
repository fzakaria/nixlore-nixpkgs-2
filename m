From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Allow user to override -target for clang
Date: Wed, 15 Jun 2022 18:23:00 +0000
Message-ID: <176152.c1156790438@nixpkgs.nixlore.dev>
In-Reply-To: <176152@nixpkgs.nixlore.dev>
References: <176152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176152#issuecomment-1156790438
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah gotcha. Yeah I think the idea is that there's an "interface" and clang and gcc can both implement it by having a file named `local-cc-cflags-before.sh` dropped into $out somewhere. I think that makes some sense. The other option would be instead of file names we'd source all files in a dir that match a pattern but that would be up to collation order and would be totally different than what is being done currently, and idk if its even warranted tbh.

I took `local` as an indicator that file has code to run vs just a list of values to be read, open to w/e name makes sense to show that distinction.

re clang vs more fine grained names. I can rename so its just for target, but some of the other files here are specific to the tool not to the features so I went with that too since only clang does -target and thus yagni.

Sounds like you want me to rename from clang -> target and maybe come up with something else more relevant than `local`. I'll do the former rn and maybe come up with a better name than local. We can discuss that separately.
