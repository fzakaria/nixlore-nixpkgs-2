From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Allow submodules to use custom `lib`/`evalModules`
Date: Sun, 27 Sep 2020 21:05:05 +0000
Message-ID: <98952.c699688037@nixpkgs.nixlore.dev>
In-Reply-To: <98952@nixpkgs.nixlore.dev>
References: <98952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98952#issuecomment-699688037
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This invites a new type of complexity when troubleshooting module system issues. We'll have to consider the possibility that other versions of the module system are integrated into e.g. the options list. Not only consider it; clearly it will happen as evidenced by the fact that this is not a two-line diff.
I'd rather have a solution where we use dependency injection to have a single version of the module system in both applications of the module system. That way you don't introduce any new surface area for incompatibilities.
The module system is already doing a fairly good job with backward compatibility on its actual interface, so we can keep leveraging that when it comes to the issue of integrating module applications.
I know it's asking a little bit more from users, allowing `lib` to be passed as an argument, but that's a small price to pay to keep the module system stable and its compatibility manageable.

So unless there's a fundamental reason why passing `lib` can't work, it's a no.

Note that it's still possible to just invoke whichever `evalModules` without `types.submodule` and use the resulting `config` attribute as desired, without causing any unexpected breakage due to module system internals changing.
