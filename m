From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] WIP: python3Packages.load_libstdcxx: init at 0.0.1
Date: Tue, 04 Apr 2023 18:12:02 +0000
Message-ID: <224686.rc1157603787@nixpkgs.nixlore.dev>
In-Reply-To: <224686.patch.735206ed3c97@nixpkgs.nixlore.dev>
References: <224686@nixpkgs.nixlore.dev> <224686.patch.735206ed3c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224686#discussion_r1157603787
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-imports-check-libstdcxx/main.cc b/pkgs/development/python-modules/python-imports-check-libstdcxx/main.cc
> @@ -0,0 +1,51 @@
> [...]
> +        Nixpkgs uses this to ensure that their python packages do not segfault just because of order of imports
> +    )pbdoc";
> +
> +  // Make sure we actually require some symbols from libstdc++
> +  // E.g. earlier we've observed the combination of [ "torch" "zmq" ]  fail
> +  // because of std::condition_variable
> +  m.def("dummy", []() {
> +    // Copy-pasted from

Actually, this is very stupid. We need a reliable way to ask for specific symbols, and we need an automatic update script for this derivation: e.g. one that objdumps the current libstdcxx, sorts symbols by versions, and takes the newest stuff.

On that note, I should rework `tests.loadOld`. The fact that it works right now is sheer accident
