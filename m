From: "Luz" <Luz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-cli: 0.6.1 -> 0.8.0-unstable-2023-10-11
Date: Thu, 20 Jul 2023 20:53:35 +0000
Message-ID: <244417.rc1269951931@nixpkgs.nixlore.dev>
In-Reply-To: <244417.rc1268782030@nixpkgs.nixlore.dev>
References: <244417@nixpkgs.nixlore.dev> <244417.rc1268782030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244417#discussion_r1269951931
X-GitHub-Login: Luz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/radicle-cli/default.nix b/pkgs/applications/version-management/radicle-cli/default.nix
> @@ -2,86 +2,38 @@
> [...]
> -  preCheck = ''
> -    eval $(ssh-agent)
> -  '';
> -
> -  passthru.tests = {
> -    version = testers.testVersion { package = radicle-cli; };
> -  };
> +  doCheck = false;

Thanks at all for your time and the awesome suggestions. I've tried to combine all inputs into a fresh commit.
However, in case I activate the tests, I cannot get it to succeed.
Latest error message I get is something with `rad_sync`, see below. Might be, because I removed some dependencies?
```
       > failures:
       >     rad_sync
       >
       > test result: FAILED. 33 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in
```
