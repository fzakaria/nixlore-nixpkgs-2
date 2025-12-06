From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `ctest` & `meson test` should be directly called in setup hooks instead of `make check` / `ninja test`
Date: Sat, 06 Dec 2025 08:19:07 +0000
Message-ID: <113829.c3619740270@nixpkgs.nixlore.dev>
In-Reply-To: <113829@nixpkgs.nixlore.dev>
References: <113829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113829#issuecomment-3619740270
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure this has been fully addressed. `ctestCheckHook` is supposed to be an incremental transition for integrating the ctest into cmake hook similar to how it was done for meson. It's mostly a hack around the fact that nixpkgs had accumulated quite a bit of implicit dependency on how the check phase is invoked with cmake and interacts poorly with the ninja hook.
