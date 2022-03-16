From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-team: init at 1.7.0
Date: Wed, 16 Mar 2022 11:22:24 +0000
Message-ID: <164372.rc827898837@nixpkgs.nixlore.dev>
In-Reply-To: <164372.rc827788585@nixpkgs.nixlore.dev>
References: <164372@nixpkgs.nixlore.dev> <164372.rc827788585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164372#discussion_r827898837
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-team/default.nix b/pkgs/applications/version-management/git-and-tools/git-team/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0nl5j64b61jw4bkf29y51svjbndmqqrqx96yaip4vjzj2dx9ywm4";
> +  };
> +
> +  vendorSha256 = null;
> +
> +  proxyVendor = true;
> +

I don't think so. At least, building the package fails when omitting proxyVendor:
```
error: builder for '/nix/store/5zlpw3hqp966wq29qf487qhrcgc4157p-git-team-1.7.0.drv' failed with exit code 1;
       last 10 log lines:
       > configuring
       > building
       > Building subPackage .
       > go: inconsistent vendoring in /private/tmp/nix-build-git-team-1.7.0.drv-0/source:
       >        github.com/fatih/color@v1.11.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >        github.com/urfave/cli/v2@v2.3.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
       >
       >        To ignore the vendor directory, use -mod=readonly or -mod=mod.
       >        To sync the vendor directory, run:
       >                go mod vendor
       For full logs, run 'nix log /nix/store/5zlpw3hqp966wq29qf487qhrcgc4157p-git-team-1.7.0.drv'.
Traceback (most recent call last):
  File "/nix/store/q369ksyp8jr1ng9fjgb6vaj61wzkk4j4-nix-update-0.5.0/bin/.nix-update-wrapped", line 9, in <module>
    sys.exit(main())
  File "/nix/store/q369ksyp8jr1ng9fjgb6vaj61wzkk4j4-nix-update-0.5.0/lib/python3.9/site-packages/nix_update/__init__.py", line 199, in main
    nix_build(options)
  File "/nix/store/q369ksyp8jr1ng9fjgb6vaj61wzkk4j4-nix-update-0.5.0/lib/python3.9/site-packages/nix_update/__init__.py", line 153, in nix_build
    run(
  File "/nix/store/q369ksyp8jr1ng9fjgb6vaj61wzkk4j4-nix-update-0.5.0/lib/python3.9/site-packages/nix_update/utils.py", line 35, in run
    return subprocess.run(
  File "/nix/store/z740mapbgfi953b61jx72c0jy3phfcy8-python3-3.9.10/lib/python3.9/subprocess.py", line 528, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command '['nix', 'build', '--experimental-features', 'nix-command', '-f', './.', 'git-team']' returned non-zero exit status 1.
```
